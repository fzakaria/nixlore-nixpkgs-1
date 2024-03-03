From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmware-workstation: 17.0.2 -> 17.5.1
Date: Sun, 03 Mar 2024 12:50:12 +0000
Message-ID: <267890.c1975150232@nixpkgs.nixlore.dev>
In-Reply-To: <267890@nixpkgs.nixlore.dev>
References: <267890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267890#issuecomment-1975150232
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VMware 17.5.1 has been released, which contains a fix for [CVE-2024-22251](https://github.com/advisories/GHSA-ch34-vwch-58hx). Does it make sense to include this point release before moving on?

As I am just a contributor, I don’t know what else would be required to get this PR merged. But given the security fixes it contains, I would be in favour of merging, even if the ISOs are currently not being found.
