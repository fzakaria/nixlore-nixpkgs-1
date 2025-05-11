From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-webui: update license with custom `Open WebUI` license
Date: Sun, 11 May 2025 13:06:22 +0000
Message-ID: <406125.c2869843969@nixpkgs.nixlore.dev>
In-Reply-To: <406125@nixpkgs.nixlore.dev>
References: <406125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406125#issuecomment-2869843969
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the switch from MIT to BSD was done in https://github.com/open-webui/open-webui/commit/a76068d69cd59568b920dfab85dc573dbbb8f131, without any obvious attempt to get permission from contributors and therefore seemingly in violation of the MIT licence they contributed their changes under (“this permission notice shall be included in all copies or substantial portions of the Software”). So “All code, modifications, or derivative works incorporated into this project prior to the incorporation of this branding clause remain licensed under the BSD 3-Clause License” seems wrong and it might not even be legal to redistribute the code.
