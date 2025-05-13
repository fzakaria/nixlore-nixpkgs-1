From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RStudio: fails to launch
Date: Tue, 13 May 2025 14:09:36 +0000
Message-ID: <406473.c2876687021@nixpkgs.nixlore.dev>
In-Reply-To: <406473@nixpkgs.nixlore.dev>
References: <406473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406473#issuecomment-2876687021
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is possible that your system `mesa` was different to the `mesa` used by the app, and it can cause similar issues to this if you don't restart your PC first. Maybe somehow that was the problem, though I didn't see any mesa updates... In any case, I'm glad it's working.
