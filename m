From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update package: streamdeck-ui 3.0.1 -> 4.1.2
Date: Thu, 04 Jul 2024 04:33:36 +0000
Message-ID: <311673.c2208101062@nixpkgs.nixlore.dev>
In-Reply-To: <311673@nixpkgs.nixlore.dev>
References: <311673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311673#issuecomment-2208101062
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm nm. Looks like I encountered a StreamController bug where it falsely displayed no stream deck available. After creating a new page the error went away. Maybe just caused by state from stremdeck-ui?
So, the flatpack app plus the udev rules appears to work. I can, at least, adjust the volume.

If it works in flatpack it's typically easy to package for nixpkgs.
