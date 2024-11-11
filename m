From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jupyter notebook package is broken and service does not work
Date: Mon, 11 Nov 2024 19:28:03 +0000
Message-ID: <355046.c2468882677@nixpkgs.nixlore.dev>
In-Reply-To: <355046@nixpkgs.nixlore.dev>
References: <355046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355046#issuecomment-2468882677
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the prompt response, the above nix-shell command works.

> Is this the case when enabled via nixos modules?

Yes. I am using the following as my starter setup. Will configure it more if this issue is fixed.
```nix
{pkgs, ...}:
{
  services.jupyter.enable = true;
  services.jupyter.password = "'sha1:1b961dc713fb:88483270a63e57d18d43cf337e629539de1436ba'"; # test
  #services.jupyter.notebookDir = "Notebooks";
}
```

![image](https://github.com/user-attachments/assets/7b7715fc-9e2d-4817-bd5b-1cc509828794)

Left: Nix-shell
Right: Service
