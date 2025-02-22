From: "GideonWolfe" <GideonWolfe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vdhcoapp: manual bootstrap required for browser integrations
Date: Sat, 22 Feb 2025 06:37:36 +0000
Message-ID: <383755.c2676052819@nixpkgs.nixlore.dev>
In-Reply-To: <383755@nixpkgs.nixlore.dev>
References: <383755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383755#issuecomment-2676052819
X-GitHub-Login: GideonWolfe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For further reference, when I start `chromium` from the CLI, I notice the following output in the terminal:

```
vdhcoapp is running successfully. This is not intended to be used directly from the command line. You should press Ctrl+C to exit. If your browser is unable to detect the coapp, run: "vdhcoapp install".
```

Which is the exact output if you were to run `vdhcoapp` in the terminal when it is already installed/running. Not sure why it's trying to be started again when `chromium` launches?
