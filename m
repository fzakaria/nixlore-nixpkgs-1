From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch-ocl: init at 0.2.0
Date: Thu, 09 Jan 2025 09:46:20 +0000
Message-ID: <349547.r2539339441@nixpkgs.nixlore.dev>
In-Reply-To: <349547@nixpkgs.nixlore.dev>
References: <349547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349547#pullrequestreview-2539339441
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Just checked again, with current versions of dependencies the build fails: https://paste.fliegendewurst.eu/2AHXPc.log#L126

`CL_MUTABLE_DISPATCH_PROPERTIES_ARRAY_KHR` and more are not defined.
