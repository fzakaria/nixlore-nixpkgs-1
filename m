From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: apparmor-d
Date: Fri, 02 Aug 2024 14:37:38 +0000
Message-ID: <331645.c2265546797@nixpkgs.nixlore.dev>
In-Reply-To: <331645@nixpkgs.nixlore.dev>
References: <331645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331645#issuecomment-2265546797
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main challenge is that the repo has a lot of hardcoded paths like `/usr`, `/opt` which are not available in NixOS. Re implementing the packaging should account for that.
