From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: azure-cli: Could not start dynamically linked executable: /home/<user>/.azure/bin/bicep
Date: Thu, 21 Mar 2024 01:01:01 +0000
Message-ID: <279870.c2010995816@nixpkgs.nixlore.dev>
In-Reply-To: <279870@nixpkgs.nixlore.dev>
References: <279870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279870#issuecomment-2010995816
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was creating the package in https://github.com/NixOS/nixpkgs/pull/285440 but didn't know how you wanted to join it to azure-cli. Is this something we can provide in path and it picks up or does it require a config setting in azure-cli to even bother looking for it? 

EDIT: bicep was merged so the binary will be available in nixpkgs.
