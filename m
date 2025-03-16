From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/litellm: init
Date: Sun, 16 Mar 2025 17:03:17 +0000
Message-ID: <390340.c2727544155@nixpkgs.nixlore.dev>
In-Reply-To: <390340@nixpkgs.nixlore.dev>
References: <390340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390340#issuecomment-2727544155
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The code looks good.
> 
> What seems a bit off to me is the need to set statedirectory runtimedorectory and workingdirectory.
> 
> I would expect you would need one of those maybe 2. I dont know the service in detail, so if this is really the case, feel free to ignore.

IMO, I don't see this as a problem. I basically copy-pasted the `open-webui` module and adapted it for this service. Do you think I should modify something?
