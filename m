From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hdfview: exit on startup
Date: Mon, 07 Oct 2024 07:35:41 +0000
Message-ID: <340048.c2396147686@nixpkgs.nixlore.dev>
In-Reply-To: <340048@nixpkgs.nixlore.dev>
References: <340048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340048#issuecomment-2396147686
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing I tried which didn't work was to run `HDFView` with `CLASSPATH` and `LD_LIBRARY_PATH` pointing to Nixpkgs' `swt.jar` and other `swt` shared objects, like how `tuxguitar`, which is the only package I could find that actually relies on our swt and is actually functional with it. All swt related improvements that help debugging this are available in:

- https://github.com/NixOS/nixpkgs/issues/219771
