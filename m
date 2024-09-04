From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] home-assistant: 2024.8.3 -> 2024.9.0
Date: Wed, 04 Sep 2024 20:27:47 +0000
Message-ID: <338722.c2329910364@nixpkgs.nixlore.dev>
In-Reply-To: <338722@nixpkgs.nixlore.dev>
References: <338722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338722#issuecomment-2329910364
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any idea why `home-assistant.tests.components.dremel_3d_printer` fails? The relevant error message is
```
requests_mock.exceptions.NoMockAddress: No mock address: POST http://1.2.3.4:80/command
```
