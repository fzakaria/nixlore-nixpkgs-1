From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs_20 fails to install some native npm packages on darwin
Date: Wed, 10 Jul 2024 22:12:40 +0000
Message-ID: <326173.c2221616066@nixpkgs.nixlore.dev>
In-Reply-To: <326173@nixpkgs.nixlore.dev>
References: <326173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326173#issuecomment-2221616066
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm..

```bash
 nix shell 'nixpkgs#nodejs_20' -c npm install node-rdkafka

added 4 packages in 53s
npm notice
npm notice New minor version of npm available! 10.5.0 -> 10.8.2
npm notice Changelog: https://github.com/npm/cli/releases/tag/v10.8.2
npm notice Run npm install -g npm@10.8.2 to update!
npm notice
```
