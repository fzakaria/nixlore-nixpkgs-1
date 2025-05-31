From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] readest: 0.9.43 -> 0.9.51; disable telemetry
Date: Sat, 31 May 2025 17:51:35 +0000
Message-ID: <411465.c2925506962@nixpkgs.nixlore.dev>
In-Reply-To: <411465@nixpkgs.nixlore.dev>
References: <411465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411465#issuecomment-2925506962
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've actually compared the upstream AppImage and our current derivation and interestingly ours doesn't connect to the telemetry servers even with the option enabled (while the AppImage does). To test, you can `Right click -> Inspect Element -> Network` then your can filter by the telemetry server URL name: `posthog`.
> 
> Basically, I think telemetry was already off, even before the changes in this PR, which might have something to do with how we build Tauri apps, but I'm not sure.

Interesting observation, thank you!
Shall I remove the added opt-out, or should we keep it just to be sure?
