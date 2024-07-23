From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-web: init at 0.9.5
Date: Tue, 23 Jul 2024 08:02:09 +0000
Message-ID: <325824.c2244525446@nixpkgs.nixlore.dev>
In-Reply-To: <325824@nixpkgs.nixlore.dev>
References: <325824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325824#issuecomment-2244525446
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is ready for review. I addressed all concerns and squashed into two commits. I'm running this package myself for a while now and it works fine. The `env` allow specifying arbitrary environment vars, which I think is the best way to go here. Multiple settings can be set during build and upstream and the build process does different things depending on what is set. The same frontend (ente-web) has to be hosted two times with different parameters for public albums to work (see commented link).
