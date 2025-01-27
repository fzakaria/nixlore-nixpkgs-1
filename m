From: "notthebee" <notthebee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] deemix: init at 4.3.0
Date: Mon, 27 Jan 2025 17:12:32 +0000
Message-ID: <377354.c2616403402@nixpkgs.nixlore.dev>
In-Reply-To: <377354@nixpkgs.nixlore.dev>
References: <377354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377354#issuecomment-2616403402
X-GitHub-Login: notthebee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify: the original repo https://github.com/bambanah/deemix provides not just the WebUI, but also a CLI tool and an Electron GUI. In its current form, my PR only includes the WebUI part.

Are the GUI and the CLI parts something we're interested in including in this package as well, or should separate packages be made for these? (e.g. `deemix-cli` and `deemix-gui`)
