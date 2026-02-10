From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-automounts: might cause orphaned mount units -> inhibiting switch generations
Date: Tue, 10 Feb 2026 05:01:45 +0000
Message-ID: <398523.c3875355104@nixpkgs.nixlore.dev>
In-Reply-To: <398523@nixpkgs.nixlore.dev>
References: <398523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398523#issuecomment-3875355104
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jmbaur Right, the test there is testing switching from configs with the (auto)mount unit to without, i.e. `fileSystems."/foo".enable = false;`
