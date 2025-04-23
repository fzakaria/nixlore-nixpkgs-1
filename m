From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] edopro: 40.1.4 -> 41.0.2
Date: Wed, 23 Apr 2025 06:41:19 +0000
Message-ID: <400930.c2823225954@nixpkgs.nixlore.dev>
In-Reply-To: <400930@nixpkgs.nixlore.dev>
References: <400930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400930#issuecomment-2823225954
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The update script fetched the latest irrlicht rev, but then overrode it with a pin, so it would never get updated automatically
Irrlicht updates only get applied [when a new edopro tag is found](https://github.com/NixOS/nixpkgs/blob/28518ea0faf270444791805900b41c0dcf6ef9cc/pkgs/by-name/ed/edopro/update.py#L42-L44) anyway, so unpinning this shouldn't apply any incompatible updates to older versions

I disagree, we are taking a package that was automatic and adding manual requirements to updating it again. We should use a bot like @r-ryantm to update the package automatically. If I enjoyed updating packages manually I wouldn't have wrote the update script. I just forgot to add the bot. 

> I only have aarch64 hardware left right now, for which there is no core available anyway, so unable to test this part. Assuming you waited abit to make sure the core doesn't just get loaded late (always took afew secs or so on my machine):

I have no idea, I compared the 24.11 version to this pr and checked everything and I can't figure out the problem but I am sure it doesn't work.
