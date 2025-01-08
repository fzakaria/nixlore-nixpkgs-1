From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splitcode: add update script; 0.30.0 -> 0.31.2
Date: Wed, 08 Jan 2025 10:30:31 +0000
Message-ID: <370167.c2577332221@nixpkgs.nixlore.dev>
In-Reply-To: <370167@nixpkgs.nixlore.dev>
References: <370167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370167#issuecomment-2577332221
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The test failed with an `GitHub Actions has encountered an internal error when running your job.` and seems to have passed now, so probably a transient error. Nothing i should need to work around.

Well, when I try to build it locally on `aarch64-linux`, it hangs indefinitely here:

![image](https://github.com/user-attachments/assets/c385eb00-9f5f-40e3-b247-46b9d82716e5)
