From: "eeedean" <eeedean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lmstudio: 0.3.6 -> 0.3.7
Date: Mon, 20 Jan 2025 22:08:47 +0000
Message-ID: <375373.c2603291003@nixpkgs.nixlore.dev>
In-Reply-To: <375373@nixpkgs.nixlore.dev>
References: <375373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375373#issuecomment-2603291003
X-GitHub-Login: eeedean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build worked out just fine. However, looks like LM Studio doesn't want to be launched from the Nix Store anymore: 
![image](https://github.com/user-attachments/assets/a4ddde7c-2370-45f5-be32-fa02950b45b3)

That's very unfortunate. I wrote a Mail at [LM Studios Team](mailto:team@lmstudio.ai) and hope for some solution. If there wont be a solution from LM Studio, we may be forced to remove the package from the repository.
