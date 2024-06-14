From: "justinkb" <justinkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ida-free: init at `8.4.240320`
Date: Fri, 14 Jun 2024 11:55:31 +0000
Message-ID: <299777.c2167864119@nixpkgs.nixlore.dev>
In-Reply-To: <299777@nixpkgs.nixlore.dev>
References: <299777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299777#issuecomment-2167864119
X-GitHub-Login: justinkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is not installing the desktop item, you are missing 

```
desktopItems = [ desktopItem ];
```

also you may want to add StartupWMClass = "IDA" to the desktop file

edit: #319810
