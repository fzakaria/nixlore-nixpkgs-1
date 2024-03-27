From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/wpa_supplicant: missing /etc/wpa_supplicant.conf
Date: Wed, 27 Mar 2024 11:05:38 +0000
Message-ID: <299466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299466
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After installing a fresh system with the following configuration:

```nix
networking.wireless = {
  enable = true;
  userControlled.enable = true;
  allowAuxiliaryImperativeNetworks = true;
  networks = ...;
};
```

the file `/etc/wpa_supplicant.conf` is not created, hence wpa_supplicant fails to start with the following error:

```
Failed to open config file '/etc/wpa_supplicant.conf', error: No such file or directory
Failed to read or parse configuration '/etc/wpa_supplicant.conf'.
```

### Notify maintainers

@rnhmjoj

### Metadata

nixpkgs 97b17f3236

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299466
