From: "aroffringa" <aroffringa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glight: init at 0.9.2
Date: Thu, 12 Jun 2025 18:33:12 +0000
Message-ID: <410800.c2967814011@nixpkgs.nixlore.dev>
In-Reply-To: <410800@nixpkgs.nixlore.dev>
References: <410800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410800#issuecomment-2967814011
X-GitHub-Login: aroffringa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've released Glight 0.9.3 ( https://github.com/aroffringa/glight/releases/tag/v0.9.3 ).

olad does not get started or stopped by glight; olad is supposed to be running all the time. This is also so that dmx devices can be configured via the website it offers ( normally at http://localhost:9090/ ). 

By the way, libxml2 was listed as a requirement but is no longer required; I've removed it as dependency from the documentation, and it may be removed as dependency from the nix package.
