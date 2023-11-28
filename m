From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bottles: Can't switch from "Library" to "Bottles" tab because `ca.desrt.dconf` dbus service is missing
Date: Tue, 28 Nov 2023 19:56:36 +0000
Message-ID: <270565.c1830626033@nixpkgs.nixlore.dev>
In-Reply-To: <270565@nixpkgs.nixlore.dev>
References: <270565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270565#issuecomment-1830626033
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ideally from a user experience standpoint `guess if you need an option and which one` kinda sucks. It would be better if dependant options could automatically be enabled or if wrappers could pop-up warnings prior to the program running that a dependency/option wasn't configured.

I 100% agree that there needs to be a way to communicate extra information from the package maintainer to the end user. However I don't think this can be done programmatically as you have to also cater for non-NixOS usage of nix packages. In this case on non-NixOS there is no option to be set, rather the user has to make sure that dconf is installed on their host OS. Also it's not always easy to check programmatically whether an option exists / is set etc. 

The only universal solution I can think of is an Arch style wiki, where each nix package gets it's own entry which contains extra information about the settings / other packages needed etc. in order for the package to work as intended. What do you think?
