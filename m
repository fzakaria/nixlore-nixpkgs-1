From: "bydmiller" <bydmiller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xorg Crash: Intermittent Crashes during GUI Session
Date: Fri, 17 Nov 2023 11:54:09 +0000
Message-ID: <268099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268099
X-GitHub-Login: bydmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## **Issue Summary:**
Xorg crashes intermittently, impacting the overall system stability.

## **Steps to Reproduce:**
1. Open multiple applications (eg: Firefox, Joplin, Keepassxc, Calibre) and use them normally.
2. Sometimes, the system crashes and logs out unexpectedly.

## **Expected Behavior:**
Xorg should run stably without crashes.

## **Actual Behavior:**
Xorg crashes with the following symptoms:
   - The screen freezes momentarily.
   - The system logs out, and I'm returned to the login screen.
   - No specific error messages are displayed on the screen.

## **Logs and Output:**
- Coredump information: http://ix.io/4LKl 

## **Additional Context:**
- This issue started occurring after I disabled samba, avahi, and docker. 

## **Attempts to Solve:**
- [x] Checked system logs for error messages.
- [x] Verified graphics drivers are up to date.

## **Related Issues:**
- None

## **Mentioned Maintainers:**
@rnhmjoj 

## **Note:**
I have followed the guidelines provided in the NixOS documentation for troubleshooting Xorg issues, but the problem persists. Please advise on further steps or information needed to resolve this issue.

## **System Information:**
- NixOS version: 23.05
- Xorg version: 1.21.1.9
- Graphics hardware: Intel Haswell-ULT

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/fyvbj5mvrvdnvhbx6hc977wsgl33pk3i-nix-info
copying path '/nix/store/fyvbj5mvrvdnvhbx6hc977wsgl33pk3i-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.1, NixOS, 23.05 (Stoat), 23.05.20231116.9fb1225`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.3`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268099
