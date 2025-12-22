From: "dec05eba" <dec05eba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpu-screen-recorder-ui: init at 1.12.2
Date: Mon, 22 Dec 2025 14:24:25 +0000
Message-ID: <369574.c3682301712@nixpkgs.nixlore.dev>
In-Reply-To: <369574@nixpkgs.nixlore.dev>
References: <369574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369574#issuecomment-3682301712
X-GitHub-Login: dec05eba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@VeilSilence The issue could still happen in that case. I believe the issue specifically in this case is having a fullscreen x11 application, even if it's in the background. If you had that and then opened a wayland native game in fullscreen you would still experience the issue. The issue would disappear if you dont have any x11 application running fullscreen or dont have any x11 application running at all. I may be able to workaround that issue, I'll have to look into it.
