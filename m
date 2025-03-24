From: "RohanHart" <RohanHart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 4.7.0.4312 -> 2024.8.5191
Date: Mon, 24 Mar 2025 17:17:47 +0000
Message-ID: <344875.c2748864058@nixpkgs.nixlore.dev>
In-Reply-To: <344875@nixpkgs.nixlore.dev>
References: <344875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344875#issuecomment-2748864058
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jaredcrean I've taken your branch and removed the additional layer of wrapping by configuring the gapps wrapper directly. That seems to have sorted the EGL and schema issues. There's still issues with the dcvclient which I'm working on now.

Branch is https://github.com/RohanHart/nixpkgs/tree/aws-workspace-2024.8.5191

Note that this is currently based off 24.11 as I think some EGL issues may be related to differences between the libraries used for the build and the ones in NixOS. I'll rebase on master once it's in a better state.
