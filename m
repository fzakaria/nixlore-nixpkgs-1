From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Sun, 01 Jun 2025 20:57:13 +0000
Message-ID: <379731.rc2119590137@nixpkgs.nixlore.dev>
In-Reply-To: <379731.rc2119556374@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.rc2119556374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2119590137
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -35,3 +35,6 @@
>  
>  - `amdgpu` kernel driver overdrive mode can now be enabled by setting [hardware.amdgpu.overdrive.enable](#opt-hardware.amdgpu.overdrive.enable) and customized through [hardware.amdgpu.overdrive.ppfeaturemask](#opt-hardware.amdgpu.overdrive.ppfeaturemask).
>    This allows for fine-grained control over the GPU's performance and maybe required by overclocking softwares like Corectrl and Lact. These new options replace old options such as {option}`programs.corectrl.gpuOverclock.enable` and {option}`programs.tuxclocker.enableAMD`.
> +
> +- [{option}`programs.ssh.startAgent`](#opt-programs.ssh.startAgent), has switched from using `gnome-keyring`, to `gcr_4`. This is due to ssh-agent support being deprecated in the upstream `gnome-keyring` project. See the [relevant upstream PR](https://gitlab.gnome.org/GNOME/gcr/-/merge_requests/67) for more details.
> +  - {option}`services.ssh.startAgent` will itself be deprecated soon. The new [{option}`services.gnome.gcr-ssh-agent`](#opt-services.gnome.gcr-ssh-agent.enable) options should be used instead.

Thanks, I had no idea but this is handy :)

Resolving the conversation since I changed the entire docs section as per my last comment.
