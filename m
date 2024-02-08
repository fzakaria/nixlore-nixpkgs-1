From: "C0rn3j" <C0rn3j@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: Warning: 'ozone-platform-hint' is not in the list of known options, but still passed to Electron/Chromium.
Date: Thu, 08 Feb 2024 19:48:42 +0000
Message-ID: <271461.c1934829672@nixpkgs.nixlore.dev>
In-Reply-To: <271461@nixpkgs.nixlore.dev>
References: <271461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271461#issuecomment-1934829672
X-GitHub-Login: C0rn3j
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/microsoft/vscode/pull/135191

There is no way to catch the warning on the Electron app side, according to a VSC dev.

Luckily support for a global env var for all electron apps was added in https://github.com/electron/electron/pull/39792
