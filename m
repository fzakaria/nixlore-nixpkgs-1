From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] satochip-utils: init at 0.4.0-beta
Date: Sun, 10 Aug 2025 18:27:15 +0000
Message-ID: <402608.c3172814393@nixpkgs.nixlore.dev>
In-Reply-To: <402608@nixpkgs.nixlore.dev>
References: <402608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402608#issuecomment-3172814393
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it normal that I have like the full python project in bin ?
```bash
ll /nix/store/hfzcm8brvsk4kacsa8v4ymz83n3m1iaz-satochip-utils-0.4.0-beta/bin/
.r--r--r--  150 root  1 janv.  1970 'api_keys (sample).ini'
.r--r--r--  138 root  1 janv.  1970 applicationMode.py
.r--r--r--  632 root  1 janv.  1970 CHANGELOG.md
.r--r--r-- 3,9k root  1 janv.  1970 constants.py
.r--r--r--  85k root  1 janv.  1970 controller.py
.r--r--r--  14k root  1 janv.  1970 frameCardAbout.py
.r--r--r-- 7,9k root  1 janv.  1970 frameCardAuthenticity.py
.r--r--r-- 4,0k root  1 janv.  1970 frameCardChangePin.py
.r--r--r-- 2,9k root  1 janv.  1970 frameCardEditLabel.py
.r--r--r--  13k root  1 janv.  1970 frameCardFactoryReset.py
.r--r--r--  10k root  1 janv.  1970 frameCardImportSeed.py
.r--r--r-- 3,4k root  1 janv.  1970 frameCardSetupPin.py
.r--r--r-- 2,2k root  1 janv.  1970 frameMenuNoCard.py
.r--r--r-- 3,5k root  1 janv.  1970 frameMenuSatocash.py
.r--r--r-- 5,9k root  1 janv.  1970 frameMenuSatodime.py
.r--r--r-- 4,0k root  1 janv.  1970 frameMenuSeedkeeper.py
.r--r--r-- 2,6k root  1 janv.  1970 frameMenuSeedkeeperBackup.py
.r--r--r--  11k root  1 janv.  1970 frameMenuSettings.py
.r--r--r-- 3,5k root  1 janv.  1970 frameMenuSettingsSatodime.py
.r--r--r-- 5,1k root  1 janv.  1970 framePopup.py
.r--r--r-- 4,6k root  1 janv.  1970 frameSatocashBalances.py
.r--r--r-- 4,9k root  1 janv.  1970 frameSatocashExportTokenv4.py
.r--r--r-- 3,5k root  1 janv.  1970 frameSatocashImportTokenv4.py
.r--r--r-- 3,2k root  1 janv.  1970 frameSatodimeOverview.py
.r--r--r-- 5,6k root  1 janv.  1970 frameSatodimeResetVault.py
.r--r--r-- 5,9k root  1 janv.  1970 frameSatodimeSealVault.py
.r--r--r-- 4,7k root  1 janv.  1970 frameSatodimeUnsealVault.py
.r--r--r--  10k root  1 janv.  1970 frameSatodimeVault.py
.r--r--r--  19k root  1 janv.  1970 frameSeedkeeperBackupCard.py
.r--r--r-- 5,2k root  1 janv.  1970 frameSeedkeeperBackupResult.py
.r--r--r-- 4,4k root  1 janv.  1970 frameSeedkeeperCardLogs.py
.r--r--r-- 6,5k root  1 janv.  1970 frameSeedkeeperGenerateMnemonic.py
.r--r--r--  11k root  1 janv.  1970 frameSeedkeeperGeneratePassword.py
.r--r--r-- 2,5k root  1 janv.  1970 FrameSeedkeeperGenerateSecretSelectType.py
.r--r--r-- 5,1k root  1 janv.  1970 frameSeedkeeperImportMnemonic.py
.r--r--r-- 4,6k root  1 janv.  1970 frameSeedkeeperImportPassword.py
.r--r--r-- 2,6k root  1 janv.  1970 frameSeedkeeperImportSecret.py
.r--r--r-- 4,9k root  1 janv.  1970 frameSeedkeeperImportSimpleSecret.py
.r--r--r-- 6,3k root  1 janv.  1970 frameSeedkeeperListSecrets.py
.r--r--r-- 8,5k root  1 janv.  1970 frameSeedkeeperShowMnemonic.py
.r--r--r-- 6,3k root  1 janv.  1970 frameSeedkeeperShowPassword.py
.r--r--r-- 4,8k root  1 janv.  1970 frameSeedkeeperShowSimpleSecret.py
.r--r--r-- 3,7k root  1 janv.  1970 frameStart.py
.r--r--r-- 3,2k root  1 janv.  1970 frameWelcome.py
.r--r--r-- 4,0k root  1 janv.  1970 frameWidgetAssetRow.py
.r--r--r-- 1,7k root  1 janv.  1970 frameWidgetAssetTab.py
.r--r--r-- 2,1k root  1 janv.  1970 frameWidgetAssetTable.py
.r--r--r-- 1,7k root  1 janv.  1970 frameWidgetCustomTextbox.py
.r--r--r-- 3,0k root  1 janv.  1970 frameWidgetExpertMode.py
.r--r--r-- 2,1k root  1 janv.  1970 frameWidgetHeader.py
.r--r--r--  540 root  1 janv.  1970 frameWidgetLabel.py
.r--r--r-- 3,6k root  1 janv.  1970 frameWidgetOwnership.py
.r--r--r-- 6,7k root  1 janv.  1970 frameWidgetPrivkeyTab.py
.r--r--r-- 7,6k root  1 janv.  1970 frameWidgetSatodimeCard.py
.r--r--r-- 3,2k root  1 janv.  1970 frameWidgetScrollableFrame.py
.r--r--r--  35k root  1 janv.  1970 LICENSE
dr-xr-xr-x    - root  1 janv.  1970 package
dr-xr-xr-x    - root  1 janv.  1970 pictures_db
dr-xr-xr-x    - root  1 janv.  1970 pysatochip
.r--r--r-- 3,9k root  1 janv.  1970 README.md
.r--r--r--  277 root  1 janv.  1970 requirements.txt
.r-xr-xr-x 2,0k root  1 janv.  1970 Satochip-Utils
.r--r--r--  36k root  1 janv.  1970 satochip_utils.ico
.r--r--r--  13k root  1 janv.  1970 satochip_utils.png
.r--r--r-- 2,6k root  1 janv.  1970 satochip_utils.py
.r--r--r--  395 root  1 janv.  1970 setup.cfg
.r--r--r-- 1,4k root  1 janv.  1970 setup.py
.r--r--r-- 8,0k root  1 janv.  1970 utils.py
.r--r--r--   80 root  1 janv.  1970 version.py
.r--r--r--  50k root  1 janv.  1970 view.py
dr-xr-xr-x    - root  1 janv.  1970 wordlist
```
