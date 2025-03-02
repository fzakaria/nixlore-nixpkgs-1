From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quartoMinimal: 1.6.39 -> 1.6.41
Date: Sun, 02 Mar 2025 15:50:31 +0000
Message-ID: <384660.c2692790587@nixpkgs.nixlore.dev>
In-Reply-To: <384660@nixpkgs.nixlore.dev>
References: <384660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384660#issuecomment-2692790587
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The platform annotation (`all`) feels wrong to me given the source is a linux release. I'll check this update out on Linux for now and if I get time to sanity check it on my Darwin machine then I can push a change that corrects the platforms metadata if needed.

[EDIT] It works on Darwin just the same.
