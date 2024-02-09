From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_k3s:_k3s=5F1=5F27_=E2=86=92_k3s=5F1=5F28?=
Date: Fri, 09 Feb 2024 00:45:08 +0000
Message-ID: <287344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287344
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ryan-bot has proposed an upgrade PR for 1.29.1: https://github.com/NixOS/nixpkgs/pull/286072

But:

Currently, at top-level, `k3s` points to `k3s_1_27`. Considering K3s/K8s needs the upgrade bump to be incremental.

k3s bump:
1) When is `k3s` going to be bumped? 
2) To which version 1.28 or 1.29? [I suppose 1.28?]

k3s removal:
3) When older packages are going to be removed?
4) Who is going to remove it?

I think, would be good to document the criteria of bumping `k3s`.
I'd prefer to keep `k3s` tag in sync with `latest` version. (Every time.)
And I think, who ever is running K3s in production should pin a version (instead of k3s rolling) and manually bump version [after doing back-ups, etc].
Thoughts?

ping @euank @mic92 @yajo @wrmilling

Reference: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/cluster/k3s/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/issues/287344
