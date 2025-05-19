From: "ultrasaw" <ultrasaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxmoxer: fix failing tests
Date: Mon, 19 May 2025 16:42:40 +0000
Message-ID: <405671.c2891654369@nixpkgs.nixlore.dev>
In-Reply-To: <405671@nixpkgs.nixlore.dev>
References: <405671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405671#issuecomment-2891654369
X-GitHub-Login: ultrasaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@undefined-moe unfortunately you might have to take it up with the developer of the `proxmoxer` dependency. I think the tests are rather sensitive to the underlying machine you build the system on. On mine it worked, and it did so as well in the hydra evaluation:

see https://hydra.nixos.org/build/297391832#tabs-build-deps

![image](https://github.com/user-attachments/assets/4f2d9052-608e-429f-b8e3-d2094e8666fc)


![image](https://github.com/user-attachments/assets/3e61efa7-e7d7-48fd-9aef-c48ef03fdbef)
