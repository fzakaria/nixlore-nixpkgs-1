From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kardolus-chatgpt-cli: init at 1.8.4
Date: Mon, 23 Jun 2025 08:17:01 +0000
Message-ID: <418977.rc2161000104@nixpkgs.nixlore.dev>
In-Reply-To: <418977.patch.48742217e289@nixpkgs.nixlore.dev>
References: <418977@nixpkgs.nixlore.dev> <418977.patch.48742217e289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418977#discussion_r2161000104
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kardolus-chatgpt-cli/package.nix b/pkgs/by-name/ka/kardolus-chatgpt-cli/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    maintainers = with maintainers; [ ralleka ];
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +      "i686-linux"
> +    ];
> +    mainProgram = "chatgpt";
> +  };

```suggestion
  meta = {
    description = "Command-line interface for ChatGPT";
    longDescription = ''
      ChatGPT CLI is a versatile tool for interacting with LLMs through OpenAI, Azure, and other popular providers like Perplexity AI and Llama.
      It supports prompt files, history tracking, and live data injection via MCP (Model Context Protocol),
      making it ideal for both casual users and developers seeking a powerful, customizable GPT experience.
    '';
    homepage = "https://github.com/kardolus/chatgpt-cli";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ ralleka ];
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
      "i686-linux"
    ];
    mainProgram = "chatgpt";
  };
```
