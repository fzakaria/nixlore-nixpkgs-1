From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: use rfc42 for nginx virtualhosts
Date: Sat, 12 Oct 2024 19:14:56 +0000
Message-ID: <346272.c2408665680@nixpkgs.nixlore.dev>
In-Reply-To: <346272@nixpkgs.nixlore.dev>
References: <346272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346272#issuecomment-2408665680
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> same as currently. You dont have to remove the current options, just rename them and keep the hardcoded option if it's needed later. And the module already has extraConfig for everything that can not be translated by nix.

The reason I brought this up is because one of the core ideas of RFC42 is to get rid of extraConfig options which is not applicable here.
