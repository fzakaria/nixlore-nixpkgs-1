From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replacing ofBorg with GitHub Actions
Date: Tue, 11 Feb 2025 07:57:58 +0000
Message-ID: <355847.c2650056732@nixpkgs.nixlore.dev>
In-Reply-To: <355847@nixpkgs.nixlore.dev>
References: <355847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2650056732
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I contacted GitHub support about those failures.

Feedback from support is as follows:

> The Actions activity throughout the NixOS/nixpkgs repo's large fork network is causing increased latency when Actions attempts to fetch workflow files for repos in the network. This is leading to startup failures, like the example you shared.
>
> Our engineering team has been aware of this issue for a bit, and have already introduced some improvements to reduce the likeliness of it happening. They are still monitoring these errors scoped to the repo and fork network while working on further improvements.
> 
> I will check with this team to see if there's any recent updates. For now, if a run experiences this error, we recommend triggering a new workflow run, if possible.

So nothing we can do about that, really.
