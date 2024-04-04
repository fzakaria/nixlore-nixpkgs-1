From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: superqt source does not exist anymore
Date: Thu, 04 Apr 2024 04:58:02 +0000
Message-ID: <301437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301437
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> nix-build -A python3Packages.superqt
these 2 derivations will be built:
  /nix/store/k0sb9135dp3dy4cqspicqjnqb46qcl5f-source.drv
  /nix/store/8mgd1kzyfibbbhb4plph6rvpn7fk2rid-python3.11-superqt-0.3.8.drv
building '/nix/store/k0sb9135dp3dy4cqspicqjnqb46qcl5f-source.drv'...

trying https://github.com/napari/superqt/archive/refs/tags/v0.3.8.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0    14    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download source from any mirror
```

nixpkgs 2a1fd0fd68621fe1df1506552b986481c8bfae6e

@SomeoneSerge

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301437
