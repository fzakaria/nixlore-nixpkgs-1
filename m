From: "IldenH" <IldenH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: Use mkEnableOption
Date: Thu, 04 Jul 2024 14:29:02 +0000
Message-ID: <324565.c2209130340@nixpkgs.nixlore.dev>
In-Reply-To: <324565@nixpkgs.nixlore.dev>
References: <324565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324565#issuecomment-2209130340
X-GitHub-Login: IldenH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are more parts of the repo which don't use mkEnableOption, should this instead be a treewide change?
https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%22whether+to+enable%22&type=code
