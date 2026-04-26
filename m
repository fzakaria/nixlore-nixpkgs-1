From: "JamesGallicchio" <JamesGallicchio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feat: support providing a secret file to frp service
Date: Sun, 26 Apr 2026 21:13:19 +0000
Message-ID: <391108.c4323014833@nixpkgs.nixlore.dev>
In-Reply-To: <391108@nixpkgs.nixlore.dev>
References: <391108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391108#issuecomment-4323014833
X-GitHub-Login: JamesGallicchio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See this section: https://github.com/fatedier/frp#authenticating-the-client

```
auth.method = "token"
auth.tokenSource.type = "file"
auth.tokenSource.file.path = "/path/to/token/file"
```

I am using it in my current config (along with LoadCredential) and it seems to work as intended.
