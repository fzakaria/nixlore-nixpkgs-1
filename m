From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llef: init at unstable-2023-10-18
Date: Fri, 12 Jan 2024 19:20:05 +0000
Message-ID: <261840.c1889827589@nixpkgs.nixlore.dev>
In-Reply-To: <261840@nixpkgs.nixlore.dev>
References: <261840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261840#issuecomment-1889827589
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius no, that's fine. I mentioned the debugserver path in https://github.com/NixOS/nixpkgs/issues/277958#issuecomment-1889825181. Not sure if it makes sense for a nixpkgs wrapper since it's a MacOS impurity and requires Xcode to be installed globally. I don't know enough about lldb to say whether we can manage it in some other way
