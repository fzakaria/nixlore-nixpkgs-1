From: "f2k1de" <f2k1de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etherpad-lite: init at 2.3.0
Date: Tue, 06 May 2025 07:01:38 +0000
Message-ID: <404423.c2853479245@nixpkgs.nixlore.dev>
In-Reply-To: <404423@nixpkgs.nixlore.dev>
References: <404423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404423#issuecomment-2853479245
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for picking up this package!
> 
> For me running the binary fails, it could very well be my fault as I haven't really read the docs, this is what I tried:
> 
>     * copy https://raw.githubusercontent.com/ether/etherpad-lite/056e777539dc9b5ef7db965740965b0f49ac388e/settings.json.template to `etherpad-settings.json` without modifying it
> 
>     * `nix run .#etherpad-lite -- --settings etherpad-settings.json --credentials etherpad-credentials.json --sessionkey etherpad-sessionkey.txt`
> 
>     * observe runtime error

Hi, please use absolute paths to which the user running the command can read and write to. 
Same goes for the database path in the settings.json
