From: "nvmd" <nvmd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inputstream-adaptive: add symlink to libcdm_aarch64_loader, remove symlink for libssd_wv
Date: Fri, 13 Sep 2024 18:00:16 +0000
Message-ID: <339580.c2349695760@nixpkgs.nixlore.dev>
In-Reply-To: <339580@nixpkgs.nixlore.dev>
References: <339580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339580#issuecomment-2349695760
X-GitHub-Login: nvmd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this on aarch64-linux (rpi5) with the latest kodi, inputstreamhelper, inputstream-adaptive: widevine-cdm library loads as expected; haven't noticed any regressions. For me this was the missing piece to finally get widevine working, thank you for bringing up this PR!
I don't have any objections functionality-wise.

Could you please maybe squash at least 2 of those 3 separate commits in this PR? I don't think there will be any value in keeping this small change split across 3 commits in a common history.
