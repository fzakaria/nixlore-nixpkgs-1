From: "kraftnix" <kraftnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] excalidraw-app: init at 0.18.0
Date: Fri, 24 Apr 2026 21:09:31 +0000
Message-ID: <421980.c4316422777@nixpkgs.nixlore.dev>
In-Reply-To: <421980@nixpkgs.nixlore.dev>
References: <421980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421980#issuecomment-4316422777
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had been using this for a while and it had been working for me until recently where the default nodejs version changed to 24.

I assumed I could get it working again via overriding `nodejs` to `nodejs_22` but for some reason the build fails saying that it is using Node 24 instead of 22.
