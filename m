From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nero-umu: init at 1.1.1
Date: Wed, 18 Jun 2025 21:36:12 +0000
Message-ID: <417756.r2940750603@nixpkgs.nixlore.dev>
In-Reply-To: <417756@nixpkgs.nixlore.dev>
References: <417756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417756#pullrequestreview-2940750603
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Working great! I think it can be merged. The obs-vkcapture issue I was having is because Nero sets `OBS_VKCAPTURE=1` as a variable, which supports only Vulkan games. I'll be submitting something upstream to make it work for OpenGL.

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
