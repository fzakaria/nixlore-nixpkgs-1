From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib/systems: move kernel configuration out of the platform structure
Date: Tue, 01 Jul 2025 09:56:39 +0000
Message-ID: <419895.c3023102909@nixpkgs.nixlore.dev>
In-Reply-To: <419895@nixpkgs.nixlore.dev>
References: <419895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419895#issuecomment-3023102909
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a heads up that some further discussion with K900 and Alyssa on Matrix has resulted in me thinking that some things could use a touch‐up here with regard to how we handle different image targets and `preferBuiltin`. If it is strongly desired to merge this in the next kernel updates batch then it should be ready for that and I can just do some more breaking changes on top, but otherwise maybe it should wait for the next batch and I can hopefully get the resulting state even cleaner
