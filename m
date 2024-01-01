From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pam: Add option for ssh-agent auth's trusted authorized_keys files
Date: Mon, 01 Jan 2024 13:54:51 +0000
Message-ID: <277620.rc1439032087@nixpkgs.nixlore.dev>
In-Reply-To: <277620.rc1438852939@nixpkgs.nixlore.dev>
References: <277620@nixpkgs.nixlore.dev> <277620.rc1438852939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277620#discussion_r1439032087
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -655,7 +655,7 @@ let
>              config_file = "/etc/security/pam_mysql.conf";
>            }; }
>            { name = "ssh_agent_auth"; enable = config.security.pam.enableSSHAgentAuth && cfg.sshAgentAuth; control = "sufficient"; modulePath = "${pkgs.pam_ssh_agent_auth}/libexec/pam_ssh_agent_auth.so"; settings = {

Thanks, I had missed those occurences :+1:
