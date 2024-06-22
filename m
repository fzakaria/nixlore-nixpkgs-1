From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use Filebeat service due to hard-coded default.
Date: Sat, 22 Jun 2024 20:14:27 +0000
Message-ID: <280535.c2184176579@nixpkgs.nixlore.dev>
In-Reply-To: <280535@nixpkgs.nixlore.dev>
References: <280535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280535#issuecomment-2184176579
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 
How do you normally deal with problems like this? Removing the option as I described above would be a breaking change, so that's probably not a good solution. Is it possible to customize the options in some way (e. g. output becomes submodule, which is set to this value by default, but can be overridden) to have the ability to disable this option?
