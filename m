From: "fpetry" <fpetry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.node-red.withNpmAndGcc does not work as expected, project support
Date: Tue, 19 Mar 2024 11:13:33 +0000
Message-ID: <280767.c2006891447@nixpkgs.nixlore.dev>
In-Reply-To: <280767@nixpkgs.nixlore.dev>
References: <280767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280767#issuecomment-2006891447
X-GitHub-Login: fpetry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also stumbled upon the problem of not being able to install nodes from the palette manager.

The description of the option ´services.node-red.withNpmAndGcc´  says:

~~~
Give Node-RED access to NPM and GCC at runtime, so ‘Nodes’ can be downloaded and managed imperatively via the ‘Palette Manager’.
~~~

Even. If this is not the correct declarative way, I would expect it to work.

A way to declare the usage of arbitrary 3rd party nodes in a declarative way would be the best solution though.
As a NixOS beginner, I did not understand the solution from @MatthewCroughan using dream2nix. Is there a comprehensive example somewhere?

This blocks moving my smarthome server to NixOS.
