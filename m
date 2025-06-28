From: "nPrevail" <nPrevail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ollama: "http://127.0.0.1:43799/completion": EOF
Date: Sat, 28 Jun 2025 04:16:13 +0000
Message-ID: <420687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420687
X-GitHub-Login: nPrevail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Ollama doesn't run, and you're met with an error

### Steps to reproduce

1. Open terminal
2. Run `ollama run <model name>`
3. Ollama will open
4. Input chat to the model in ollama
5. Output: `Error: POST predict: Post "http://127.0.0.1:43799/completion": EOF`

### Expected behaviour

Ollama is supposed to run and run a LLM

### Screenshots

_No response_

### Relevant log output
```console
### Relevant log output


Error: POST predict: Post "http://127.0.0.1:43799/completion": EOF

```
Server log:
https://pastebin.com/G6whWmkZ

### Additional context

[server_debug_ollama.txt](https://github.com/user-attachments/files/20958783/server_debug_ollama.txt)

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.11, NixOS, 25.05 (Warbler), 25.05.804936.a676066377a2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/zlc6g9gnww4c7ab6pyl16abql29wi3df-nixos-25.05/nixos`

### Notify maintainers

[abysssol](https://github.com/abysssol) <[abysssol@pm.me](mailto:abysssol@pm.me)>
[Mostly Void](https://github.com/dit7ya) <[7rat13@gmail.com](mailto:7rat13@gmail.com)>
[Enno Lohmeier](https://github.com/elohmeier) <[elo-nixos@nerdworks.de](mailto:elo-nixos@nerdworks.de)>
[Pavol Rusnak](https://github.com/prusnak) <[pavol@rusnak.io](mailto:pavol@rusnak.io)>

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/420687
