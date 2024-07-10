From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages: Add OpenStack Octavia client and Neutron bindings
Date: Wed, 10 Jul 2024 14:09:49 +0000
Message-ID: <322593.rc1672351669@nixpkgs.nixlore.dev>
In-Reply-To: <322593.patch.3730b2575bc3@nixpkgs.nixlore.dev>
References: <322593@nixpkgs.nixlore.dev> <322593.patch.3730b2575bc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322593#discussion_r1672351669
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-octaviaclient/default.nix b/pkgs/development/python-modules/python-octaviaclient/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  meta = with lib; {
> +    description = "OpenStack Octavia Command-line Client";
> +    homepage = "https://opendev.org/openstack/python-octaviaclient/";
> +    license = licenses.asl20;
> +    maintainers = teams.openstack.members;
> +  };
> +}
> +

```suggestion
```
there are two here, we only want one final new line
