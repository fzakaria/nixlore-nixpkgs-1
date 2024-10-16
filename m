From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glog: 0.6.0 -> 0.7.1
Date: Wed, 16 Oct 2024 15:16:26 +0000
Message-ID: <289608.c2417138098@nixpkgs.nixlore.dev>
In-Reply-To: <289608@nixpkgs.nixlore.dev>
References: <289608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289608#issuecomment-2417138098
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `sed -i 52i` with offsets will not be very reliable if upstream changes.

> Would it be possible to rewrite them with [`substituteInPlace`](https://nixos.org/manual/nixpkgs/stable/#fun-substitute) with `--replace-fail`, so we can get a good error when upstream diverges so the patch no longer applies?

* caffe:
  ![image](https://github.com/user-attachments/assets/d6a87d91-48f5-46ad-ac9f-f2c6bcc0589a)

* trust-store:
  ![image](https://github.com/user-attachments/assets/fe90df78-c6d7-460b-a6e0-2245a5fc6fd8)

* python3Packages.opensfm
  ![image](https://github.com/user-attachments/assets/038a78e4-5234-4101-8abc-89cc07c66252)

FYI I don't have permission for pushing code to this PR and I can only suggest code here through human communication. I could open a new PR, but then, is it desirable? Likely not.

Alternatively, cherry-pick is available from:
- https://github.com/superherointj/nixpkgs/tree/auto-update/glog

Feel free to proceed as you wish.
