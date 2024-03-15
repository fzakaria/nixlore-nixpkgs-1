From: "emhamm" <emhamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: remove hardcoded ntp servers
Date: Fri, 15 Mar 2024 15:17:01 +0000
Message-ID: <295927.c1999887640@nixpkgs.nixlore.dev>
In-Reply-To: <295927@nixpkgs.nixlore.dev>
References: <295927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295927#issuecomment-1999887640
X-GitHub-Login: emhamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds silly, i get it. 

I can not control in which environment those systems will be deployed and there is a way for users to set NTP servers on a running system. They are not enabled to change the nixos config nor can I if there is simply no way to connect to the systems. So I may not simply disable timesyncd and go on. If they choose not to configure any NTP servers, the fallback servers are used and then their systemlog gets cluttered with those error messages. To disable those fallback servers solves this.
