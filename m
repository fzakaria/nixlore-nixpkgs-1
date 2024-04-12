From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Specifying `projectFile` as a path rather than string for `buildDotnetModule` causes duplicate assembly attributes error on build
Date: Fri, 12 Apr 2024 13:47:27 +0000
Message-ID: <301735.c2051797619@nixpkgs.nixlore.dev>
In-Reply-To: <301735@nixpkgs.nixlore.dev>
References: <301735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301735#issuecomment-2051797619
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding a check and giving a meaningful error would be the best approach here. It'd improve UX without having to do any drastic changes
