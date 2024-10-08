From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: dsnote
Date: Tue, 08 Oct 2024 03:28:29 +0000
Message-ID: <306838.c2398703264@nixpkgs.nixlore.dev>
In-Reply-To: <306838@nixpkgs.nixlore.dev>
References: <306838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306838#issuecomment-2398703264
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made some further progress, I probably won't have anymore time to work on this, so feel free to pick up from where I left off: https://github.com/Enzime/nixpkgs/blob/add/dsnote/pkgs/by-name/ds/dsnote/package.nix

The `BUILD`/`DOWNLOAD` CMake flags configure whether `dsnote` tries to download the sources and build them or find the libraries using `pkg_search_module` see: https://github.com/mkiol/dsnote/blob/8c806dabe33a6339603684f4275edacec05ab11f/CMakeLists.txt#L22-L55

For anyone who picks this up in future, the dependencies you'll need to package are listed here: https://github.com/mkiol/dsnote/blob/8c806dabe33a6339603684f4275edacec05ab11f/flatpak/net.mkiol.SpeechNote.yaml
