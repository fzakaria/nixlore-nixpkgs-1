From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace pname with string literal
Date: Thu, 19 Jun 2025 23:54:48 +0000
Message-ID: <417886.c2989428809@nixpkgs.nixlore.dev>
In-Reply-To: <417886@nixpkgs.nixlore.dev>
References: <417886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417886#issuecomment-2989428809
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested with `nix-build ... --check`:

# scripted:

cargo-llvm-cov.src
cargo-xbuild.src
defaultbrowser.src
dep-tree.src
duti.src
git-machete.src
gnome-session-ctl.src
graphite-gtk-theme.src
gtk-mac-integration-gtk2.src
gtk-mac-integration-gtk3.src
gtk-mac-integration.src
holo-build.src
kanidm.src
kanidmWithSecretProvisioning.src
kanidmWithSecretProvisioning_1_4.src
kanidmWithSecretProvisioning_1_5.src
kanidmWithSecretProvisioning_1_6.src
kanidm_1_4.src
kanidm_1_5.src
kanidm_1_6.src
kddockwidgets.src
libcrossguid.src
m-cli.src
matcha-gtk-theme.src
mlxbf-bootctl.src
nix-template.src
os-prober.src
osx-cpu-temp.src
pam-reattach.src
poetryPlugins.poetry-plugin-export.src
poetryPlugins.poetry-plugin-up.src
pulseaudio-ctl.src
pulseaudio-module-xrdp.src
qogir-theme.src
quickwit.src
reversal-icon-theme.src
scenic-view.src
sierra-gtk-theme.src
spacebar.src
tracee.src

# special cases

clps2c-compiler.srcs
keeperrl.srcs
mojave-gtk-theme.srcs
ocf-resource-agents.inputs.resource-agentsForOCF.src
sing-geoip.generator.src

# diff only:

nvidia-docker
photoprism
