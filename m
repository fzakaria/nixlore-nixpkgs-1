From: "notthebee" <notthebee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] deemix: init at 4.3.0
Date: Wed, 29 Jan 2025 14:35:22 +0000
Message-ID: <377354.c2621829266@nixpkgs.nixlore.dev>
In-Reply-To: <377354@nixpkgs.nixlore.dev>
References: <377354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377354#issuecomment-2621829266
X-GitHub-Login: notthebee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > To clarify: the original repo https://github.com/bambanah/deemix provides not just the WebUI, but also a CLI tool and an Electron GUI. In its current form, my PR only includes the WebUI part.
> > Are the GUI and the CLI parts something we're interested in including in this package as well, or should separate packages be made for these? (e.g. `deemix-cli` and `deemix-gui`)
> 
> IMO separate packages should be made, but they would be very much appreciate. I've been wanting to try out this tool for a while!

In that case I should probably rename the package and the service to deemix-webui before the PR is merged
