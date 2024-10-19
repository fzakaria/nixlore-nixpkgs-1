From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/suricata: Fix module and add to module-list
Date: Sat, 19 Oct 2024 18:06:41 +0000
Message-ID: <349826.c2424112649@nixpkgs.nixlore.dev>
In-Reply-To: <349826@nixpkgs.nixlore.dev>
References: <349826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349826#issuecomment-2424112649
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might want to remove `import = [ [...] ../modules/services/networking/suricata/default.nix ]` from nixos/tests/suricata.nix (in a separate commit).
