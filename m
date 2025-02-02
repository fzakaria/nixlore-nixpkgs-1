From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: element-desktop: mic and cam not working on element call
Date: Sun, 02 Feb 2025 12:12:39 +0000
Message-ID: <378794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378794
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

When entering an "element call" either direct call or video room, others can't see my cam nor here the sound coming from my mic.

![Image](https://github.com/user-attachments/assets/785ebaff-c3ac-4447-8442-a492c91075cc)

For the record, classical call (direct call and jitsi calls) are working fine but as "element call" is about to replace them, it would be nice they also work.

### Steps to reproduce

- join or launch an "element call" either a direct or a video room
- mic is activated
- cam is activated and I can see myself
- other members can't hear me nor see me

### Expected behaviour

other participants of the "element call" should here and see me.

### Screenshots

Not very relevant as if I take a screenshot, I see myself as I see others (and I hear everybody). Other don't see me nor hear me.

### Relevant log output

```console

```

### Additional context

I'm using Cosmic and Wayland.
I'll try if it is the same with Gnome.

### System metadata

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.74, NixOS, 24.11 (Vicuna), 24.11.20250130.666e1b3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/qc962c2cqh7iy4m4mkh70x0wpl20bxsz-source`

### Notify maintainers

@Ma27
@fadenb 
@mguentner 
@Ralith 
@dali99 
@sumnerevans 
@NickCao 
@teutat3s 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/378794
