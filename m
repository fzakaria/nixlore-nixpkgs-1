From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xenia-canary: init at 0-unstable-2025-06-07
Date: Tue, 10 Jun 2025 11:27:33 +0000
Message-ID: <415209.c2958791879@nixpkgs.nixlore.dev>
In-Reply-To: <415209@nixpkgs.nixlore.dev>
References: <415209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415209#issuecomment-2958791879
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Loads ISOs well, but in a test game, when I get this message:

![image](https://github.com/user-attachments/assets/8bb0ae9a-8ece-42dd-ae56-dac8f66bf578)

It just crashes after relaunching xenia.

```
terminate called after throwing an instance of 'xe::kernel::reenter_exception'
Aborted (core dumped)
```

Don't know if that's an expected upstream issue or nix packaging.
