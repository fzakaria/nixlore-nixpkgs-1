From: "asmir-abdulahovic" <asmir-abdulahovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stm32cubemx: Can't initiate JxBrowser engine
Date: Tue, 09 Jan 2024 23:35:22 +0000
Message-ID: <272342.c1883961927@nixpkgs.nixlore.dev>
In-Reply-To: <272342@nixpkgs.nixlore.dev>
References: <272342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272342#issuecomment-1883961927
X-GitHub-Login: asmir-abdulahovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

JxBrowser seems packed into CubeMX.
```
0:28:49.846 DEBUG Finding chromium-linux64-arm.7z... [FAIL]
```
Maybe indicates that they didn't put arm version.
