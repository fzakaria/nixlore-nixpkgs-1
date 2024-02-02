From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enable MS-compatible secure boot with OVMF
Date: Fri, 02 Feb 2024 20:55:19 +0000
Message-ID: <284874.c1924684382@nixpkgs.nixlore.dev>
In-Reply-To: <284874@nixpkgs.nixlore.dev>
References: <284874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284874#issuecomment-1924684382
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you give a shot with:
```
OVMF.override {
          secureBoot = true;
          systemManagementModeRequired = true;
        }
```

Until that is fixed, introducing `systemManagementModeRequired` will just cause confusion as it just hangs.
