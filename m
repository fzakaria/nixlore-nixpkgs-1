From: "macaquinyho" <macaquinyho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.huawei_solar: init at 1.4.1
Date: Tue, 07 Jan 2025 11:50:49 +0000
Message-ID: <360835.c2575093328@nixpkgs.nixlore.dev>
In-Reply-To: <360835@nixpkgs.nixlore.dev>
References: <360835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360835#issuecomment-2575093328
X-GitHub-Login: macaquinyho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ┃ > Checking runtime dependencies for huawei_solar-2.3.0-py3-none-any.whl ┃ > - pymodbus<3.7,>=3.6.8 not satisfied by version 3.8.1
>
> Looks like we're on a newer pymodbus version now. 🫣

The author of the component says that when 2025.2 is available it will support pymodbus 3.8.X, and the new huawei_solar beta only works with pymodbus >=3.8.2 https://github.com/wlcrs/huawei_solar/releases/tag/1.5.0b2.

Could we backport this to 24.11? It works as is, but your builder changes are not in 24.11.
