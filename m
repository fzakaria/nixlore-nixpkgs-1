From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: 1.9.0 -> 1.15.0-rc.3
Date: Thu, 18 Jan 2024 10:53:51 +0000
Message-ID: <278969.c1898247682@nixpkgs.nixlore.dev>
In-Reply-To: <278969@nixpkgs.nixlore.dev>
References: <278969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278969#issuecomment-1898247682
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More information: there is work ongoing for allowing to configure the ldconfig path as well as the invocation parameters on https://gitlab.com/nvidia/container-toolkit/container-toolkit/-/merge_requests/525 -- already mentioned in https://github.com/NixOS/nixpkgs/pull/278969#issuecomment-1888361106.

This is going to help on our use case, we will be able to get rid of the patching for the ldconfig and potentially the generated CDI spec tweaking.
