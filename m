From: "19119294973" <19119294973@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Docker I run the docker run - ring casascan m gitlab: fluidattacks/universe @ trunk/skims scan boultfit/config yaml instructions, and successful, However, the Fluid-Attacks-Results.csv file was not generated.
Date: Thu, 22 Feb 2024 10:25:09 +0000
Message-ID: <290617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290617
X-GitHub-Login: 19119294973
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My config.yaml is as follows:
`namespace: boultfit

output:
  file_path: ./Fluid-Attacks-Results.csv
  format: CSV

working_dir: .

path:
  include:
    - /app/release/app-release.apk

checks:
- F001
- F004
- F008
- F009
- F010
- F011
- F012
- F015
- F016
- F017
- F020
- F021
- F022
- F023
- F031
- F034
- F035
- F037
- F042
- F043
- F052
- F055
- F056
- F058
- F073
- F075
- F079
- F080
- F082
- F085
- F086
- F089
- F091
- F092
- F094
- F096
- F098
- F099
- F100
- F103
- F107
- F112
- F120
- F127
- F128
- F129
- F130
- F131
- F132
- F133
- F134
- F143
- F160
- F176
- F177
- F182
- F200
- F203
- F206
- F207
- F211
- F234
- F239
- F246
- F247
- F250
- F252
- F256
- F257
- F258
- F259
- F266
- F267
- F268
- F277
- F281
- F300
- F313
- F320
- F325
- F333
- F335
- F338
- F346
- F363
- F372
- F380
- F381
- F393
- F394
- F396
- F398
- F400
- F401
- F402
- F406
- F407
- F408
- F409
- F411
- F412
- F413
- F414
- F416
- F418

language: EN`
![image](https://github.com/NixOS/nixpkgs/assets/86782766/999d2bb2-995c-4e5e-8b8c-fa2871327b60)
However, Fluid-Attacks-Results.csv was not generated in my file
![image](https://github.com/NixOS/nixpkgs/assets/86782766/92f2b909-daaf-455e-a565-c347e7a7f659)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290617
