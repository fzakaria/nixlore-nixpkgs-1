From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keyguard: 1.10.0 -> 1.10.1
Date: Sun, 02 Mar 2025 12:02:11 +0000
Message-ID: <386363.patch.8c1511e8be27@nixpkgs.nixlore.dev>
In-Reply-To: <386363@nixpkgs.nixlore.dev>
References: <386363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386363/commits/8c1511e8be27c14d938d8368d2aaad924d99a8c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keyguard/deps.json   | 907 +++++++++++++--------------
 pkgs/by-name/ke/keyguard/package.nix |   6 +-
 2 files changed, 455 insertions(+), 458 deletions(-)

diff --git a/pkgs/by-name/ke/keyguard/deps.json b/pkgs/by-name/ke/keyguard/deps.json
index 14c9cbcb90b6..c59b0ad7ec06 100644
--- a/pkgs/by-name/ke/keyguard/deps.json
+++ b/pkgs/by-name/ke/keyguard/deps.json
@@ -132,8 +132,8 @@
   "androidx/compose#compose-bom/2023.10.01": {
    "pom": "sha256-brBsrckwx2qUp+PRzAYIkCdbYUJ7lpM9YFT09kHrGeE="
   },
-  "androidx/compose#compose-bom/2024.12.01": {
-   "pom": "sha256-cRjoO1KMoxUtnCeK/pxs03Bi20nvAfg420y0pjQfZOY="
+  "androidx/compose#compose-bom/2025.02.00": {
+   "pom": "sha256-yzzVxBvXkTcsRM3RNkbuoELXaLS4ZS4bcv37gcLUJ0U="
   },
   "androidx/compose/animation#animation-android/1.8.0-alpha03": {
    "module": "sha256-OkaEc+HUXBAZBfiz0fVHYwQYeV5sNuCx98qEcGntc0Y=",
@@ -379,13 +379,13 @@
   "androidx/customview#customview/1.0.0": {
    "pom": "sha256-zp5HuHGE9b1eE56b7NWyZHbULXjDG/L97cN6y0G5rUk="
   },
-  "androidx/databinding#databinding-common/8.8.0": {
+  "androidx/databinding#databinding-common/8.8.1": {
    "jar": "sha256-Zsq4JjnawPbCQzRkwJOwdNYIxLuIfsOKm4vErJgSZzI=",
-   "pom": "sha256-2IeF64gYlPW6Z9vgAf+bWsaqLru/10zh75bUK89ZGbU="
+   "pom": "sha256-KSlava1jVfvFJwmlbhcKLgFrZXmlx0Moa5NkaO4oyk8="
   },
-  "androidx/databinding#databinding-compiler-common/8.8.0": {
-   "jar": "sha256-u8B72Q4qjRIu7ZtTd8s10VbJLCeYMndG10L18Gk6NYc=",
-   "pom": "sha256-TR/44itcdDltXg7evUsgO+vEoLZV72zyElxxr4GMNmM="
+  "androidx/databinding#databinding-compiler-common/8.8.1": {
+   "jar": "sha256-kDTOYjZJ4/aywUvOjZAADCXSsqHaIqr4qWGQO97Pc8o=",
+   "pom": "sha256-NSbZ4wp38x9u+eWy7Agq5fsG0VcM48QyAoT0wF1zH9U="
   },
   "androidx/datastore#datastore-android/1.1.2": {
    "module": "sha256-z4KjyWZ7U1BlQV/NeNlditdD4CKS/nvg5nNGcpq4afY=",
@@ -764,16 +764,16 @@
    "module": "sha256-RlwbR1AJLr8LAx4G7P2AEffhWs6NzLHkxH1An3e+y6A=",
    "pom": "sha256-GuzFFWca/IS1/1so1Yle+0Q93atJ3VzHQAl2oc/FEMk="
   },
-  "com/android#signflinger/8.8.0": {
+  "com/android#signflinger/8.8.1": {
    "jar": "sha256-wdyixoNjTuGilCmPnHF5V4r2qG4IC9xA+WGRW8XIFC8=",
-   "pom": "sha256-AG0P7dhYwY82owPh3p/fAGkHAxvPR/NkC83Bl7s++zA="
+   "pom": "sha256-n4nhhmn7LokUhm+ppALCtmLo+3gcj7Lym4PobsjGIzQ="
   },
-  "com/android#zipflinger/8.8.0": {
+  "com/android#zipflinger/8.8.1": {
    "jar": "sha256-gd1IVhilCaMjWSm56xMJHYhEUmYd5s5aRcw4scVVQhw=",
-   "pom": "sha256-76qCmEhKD2kIvheQFW6H75liJVGYqViMuJnm25G+YG8="
+   "pom": "sha256-c5VG1n7zdW97C5tAC72BHMBfrUrg1v3dnTj3uhcRCPQ="
   },
-  "com/android/application#com.android.application.gradle.plugin/8.8.0": {
-   "pom": "sha256-9Vt5jRKfLLRRxmlsIIIJ/0R7IDb1btIvWdtwx1wSLnM="
+  "com/android/application#com.android.application.gradle.plugin/8.8.1": {
+   "pom": "sha256-CliYTHhDBYZ1mGLwXOqPJ9JFrjnJfFlPx1mOYjbX3XE="
   },
   "com/android/billingclient#billing-ktx/7.1.1": {
    "pom": "sha256-PMPwTqj+PMOAi75eG0Y/3jQzM1RDOqeRERHQzK6Dt9g="
@@ -781,112 +781,112 @@
   "com/android/billingclient#billing/7.1.1": {
    "pom": "sha256-S+5D2uFUS1LoqOUCefEyBPcrve1/ECdDCbG4ekhLdgU="
   },
-  "com/android/databinding#baseLibrary/8.8.0": {
+  "com/android/databinding#baseLibrary/8.8.1": {
    "jar": "sha256-eUETcJ2rIbBsJis3lec8twj7rK5hcV80Nh4a9iN6GHA=",
-   "pom": "sha256-tU0tLvQmt+RVCo3AN5v0AWDc/KGz2TaVQBRBdXmly6M="
+   "pom": "sha256-htQ90M3utjBbuoJIrUjb71KSq2W5oDT2uRfyL8JrEOk="
   },
-  "com/android/library#com.android.library.gradle.plugin/8.8.0": {
-   "pom": "sha256-XnoS+DsGzPbMKeCDIErQp2tM/VhNslzhfygyqTdMGzE="
+  "com/android/library#com.android.library.gradle.plugin/8.8.1": {
+   "pom": "sha256-+kxrsl+2dqoGw3aKX3HNOPK52HThTCKZU/hS+dVH7QI="
   },
-  "com/android/test#com.android.test.gradle.plugin/8.8.0": {
-   "pom": "sha256-rBqEBLyE6qp/bIJZjtj72eVbJ+iI7pZmfZ6YnM3Y5AA="
+  "com/android/test#com.android.test.gradle.plugin/8.8.1": {
+   "pom": "sha256-bBKhlc5UQhqmgfTwmi5lCffoUtbiM+NN6fZtOasdQ98="
   },
-  "com/android/tools#annotations/31.8.0": {
+  "com/android/tools#annotations/31.8.1": {
    "jar": "sha256-slmV+nsiDTX7uOMl3wcfgpFpG/uv+XNMmOOPRewqc+4=",
-   "pom": "sha256-j4rRvRCR61bNCEGyTMa13HEqq77RGzFKvpWPC+uihoU="
+   "pom": "sha256-LU47Mrn/Y9O5RoiHlL4sYSflkABHnTCNHl5MFcMtj7Y="
   },
-  "com/android/tools#common/31.8.0": {
-   "jar": "sha256-TSN4Q0mRHPkyAYEUvtKR9SynnBXjC+EHbrRmCujEMBo=",
-   "pom": "sha256-LRllN+IOsB+NVMRUCB0QGsfnowAZN4bNBY9IALsd8pk="
+  "com/android/tools#common/31.8.1": {
+   "jar": "sha256-SIUQH5eSd8VDbCNQ6Sr8Xu8FzzzOI1Ytg9hC8dpUhRQ=",
+   "pom": "sha256-fSY2Q0AblhtCAdbsfPCfmjJOp1FiqmSUfY4XGK7EuHE="
   },
-  "com/android/tools#dvlib/31.8.0": {
+  "com/android/tools#dvlib/31.8.1": {
    "jar": "sha256-488/3JR3iN7o1bqnbLcqZlcRdLxHQe3w47q5enypDhs=",
-   "pom": "sha256-dlgMypK/qT0dXNi2xB9NIaARThT5VKHSyJMr0I9s3xU="
+   "pom": "sha256-tgP4rVH0+q5CbsPv7cdcycfLUTDmmkRpAe2dICXWIDU="
   },
-  "com/android/tools#repository/31.8.0": {
+  "com/android/tools#repository/31.8.1": {
    "jar": "sha256-+TdsaBL4d2qGW16agXfFDCe/wD2+KcJuRq0pdjlsyFY=",
-   "pom": "sha256-VImJkN0PhLygSdn1dYVC/4IAEbVQB47WS+S7+v/Rhgs="
+   "pom": "sha256-cDMcze+J7TK+ajk3Aihg4baQgPItGow7bNvuqZMAa/s="
   },
-  "com/android/tools#sdk-common/31.8.0": {
+  "com/android/tools#sdk-common/31.8.1": {
    "jar": "sha256-u/y8yx1jIkonBLFSGosCk8ahzd7TkgVyv6rJoCGm3oY=",
-   "pom": "sha256-WIyP/lufou7z/kqFK091OzU1FcDRmrYV3LQgnOyb+uI="
+   "pom": "sha256-ppxp9OEw19URD4pbLNKc52hz4sBUMyM/TAI8flpCfTM="
   },
-  "com/android/tools#sdklib/31.8.0": {
+  "com/android/tools#sdklib/31.8.1": {
    "jar": "sha256-jHONPAqkB/RG+R0wwPTJSJ/KoMadr0WeMvCTHZaKm/4=",
-   "pom": "sha256-TPgV3CDUNXxuFQ5CGJFGK+nURPlm51VHjBLzOhrLtbU="
+   "pom": "sha256-AbMZC6Ge1vNBXEI/mDSxwgn+cJmmWqnK5v/O0O0unVY="
   },
-  "com/android/tools/analytics-library#crash/31.8.0": {
+  "com/android/tools/analytics-library#crash/31.8.1": {
    "jar": "sha256-zKl6wpoTKb0xCj6DK25X9GIn5QGqUpwApj3yF8XX30E=",
-   "pom": "sha256-/T6faEywwdYrH/QQ9yil2PBWqCPY1yVxvtfZ0/HXstk="
+   "pom": "sha256-HemOXqdcguTga+ef0FO9kfSDazsDwS+kiB7m0D0u724="
   },
-  "com/android/tools/analytics-library#protos/31.8.0": {
+  "com/android/tools/analytics-library#protos/31.8.1": {
    "jar": "sha256-ecd+mendqcNfUT784zsgPDzQrmoS4vhVmnG18teHjto=",
-   "pom": "sha256-gLWaKY/pUgo3/3Igy1wFEimwAj7yWgmN7zgF5INT2D8="
+   "pom": "sha256-PTIER3XhWAGTIxzMJVesCZdAxwFQ4QBA/ffqN3MgxfA="
   },
-  "com/android/tools/analytics-library#shared/31.8.0": {
+  "com/android/tools/analytics-library#shared/31.8.1": {
    "jar": "sha256-m0c1kibJs0NqxPySEyHBBxjdGFTLqld1+6+UM/8saWA=",
-   "pom": "sha256-TNjklaUfCLTQzpnOjZSxZw2L8iRkySrr38dc0BQOQhY="
+   "pom": "sha256-iqh2I/lZ7+41lcYEqSma2z2+2owceKR8WkbUYpdFXf0="
   },
-  "com/android/tools/analytics-library#tracker/31.8.0": {
+  "com/android/tools/analytics-library#tracker/31.8.1": {
    "jar": "sha256-B9blp3ExfmHuyzprbjYdCD9+0DsGpYohDPq9E97Z7rs=",
-   "pom": "sha256-IKYLjgGXcM2gMGuv9ruTxUC8xWwpPVrVwhkmc1YFz18="
+   "pom": "sha256-fwSEUuVatP2amKZ71Y+FKy26Ci37hNoiv+KGegNURuA="
   },
-  "com/android/tools/build#aapt2-proto/8.8.0-12006047": {
-   "jar": "sha256-86uQlcl7R0Dj4TlK1HadjJ0rnArv38z+0SClPCeWr68=",
-   "module": "sha256-9rwXjnexs4Oiw9lJPT8oOkHiVB7STlrd1nH8KnN1zMI=",
-   "pom": "sha256-G1VQdnYSIiV0tX2h9l/fgP1jzINzGi1AL3cWJX/HYLM="
+  "com/android/tools/build#aapt2-proto/8.8.1-12006047": {
+   "jar": "sha256-8UkoNHKMlTAK2NTrsOXwM/MTkXO5W4YudjAr0aIq3xc=",
+   "module": "sha256-XrSrzCwjSXZi0Di4iDEgE7qyFpK/a2n89X2YQT/4aaU=",
+   "pom": "sha256-smF34R3m2gbr77iReithk+hMxpr7Od5mz5fEo0ekNZM="
   },
-  "com/android/tools/build#aaptcompiler/8.8.0": {
-   "jar": "sha256-Tjq13JGbQErjBWtzE8skDz2Dr3vBiPcVLs71nPSiQsY=",
-   "module": "sha256-EUrf/bs137XxLKftyhUYW4CSrJVyjJS8s4iQMfnU05M=",
-   "pom": "sha256-FawNzhd1MtCDCv0kDZMJ2GV5Xxa4b4knNcYuRZvgfE4="
+  "com/android/tools/build#aaptcompiler/8.8.1": {
+   "jar": "sha256-vspUz18h8AfcMpPeYzuE0hWl8RIw7sGy1XxCAjQv7Cs=",
+   "module": "sha256-OO/1nfnakIcfUOglNhVoOXtIC+N1Vvu6fZGVoL3bxuI=",
+   "pom": "sha256-rLeV7mwCjdiGtf4itS8yYD0SpEj3+fS9dSqpyrARJdA="
   },
-  "com/android/tools/build#apksig/8.8.0": {
+  "com/android/tools/build#apksig/8.8.1": {
    "jar": "sha256-wHDtE5RinXRkGqCQb2Cy/6Hud+Y2ah+TQ39ZcXsa64k=",
-   "pom": "sha256-JIv5ThH48f82S6Lmhgdqu7rusYWOQ0p8CufwD9+8A/w="
+   "pom": "sha256-DB8/nVm2GGFxBmuyBtahvL5PAAIk6UhresyxUao0NEo="
   },
-  "com/android/tools/build#apkzlib/8.8.0": {
+  "com/android/tools/build#apkzlib/8.8.1": {
    "jar": "sha256-HBpn1vTxhkJ6wWbrqg3YZ/WV1RRPySUlKwX/udGhVrc=",
-   "pom": "sha256-lPHldZcGz+m6OA30jllUOztaFVX4Bdq02gE0oITNph4="
+   "pom": "sha256-d6KzOH81Fi63zPjFeOyJ4vEmoOyvNGabD94ZfA03eoA="
   },
-  "com/android/tools/build#builder-model/8.8.0": {
-   "jar": "sha256-uTxbvxiA1Do+5+Bz0VILFQQ4i+T9AXuuAgqMNPFf3PQ=",
-   "module": "sha256-yXrcrXptW+sEycuyHJUICe274EDOxlA+h5QCrttyeV4=",
-   "pom": "sha256-06tSP6JLqajYQFEtzfGO9J1xfqHPnMJf3J6caRjsrK4="
+  "com/android/tools/build#builder-model/8.8.1": {
+   "jar": "sha256-wxPCjPetHNqvsuMUuaTsEuPZgmyqyGJ1apBhGyT3AdE=",
+   "module": "sha256-OiSgJD95dlH5TUBRrNyn4C4W6KvLq+hHjAb/uajDzu4=",
+   "pom": "sha256-AxogkMKLxWKPub6fq11gAriEo0jzla28O8zC+cRrC6o="
   },
-  "com/android/tools/build#builder-test-api/8.8.0": {
-   "jar": "sha256-jCVKBgyot+jFuU0eix8f13A050DDiuya1OS9kwbMZEY=",
-   "module": "sha256-cN5Fxy0hteny7XzHHSYmNfFOb7YeTgjla9Oa5nGO2wI=",
-   "pom": "sha256-oOr3Wj7IPUoJ/YlOTchnqCqTqA3Oh8NoFkncGugaLH8="
+  "com/android/tools/build#builder-test-api/8.8.1": {
+   "jar": "sha256-md561uGRuccpu1Qn1UrKN4OJgQwk/RjXlKc9CXFYYrY=",
+   "module": "sha256-NI+U+FNExVi4EeY+cxkU+fiI/tAXR9JO0JsEy7ltnpY=",
+   "pom": "sha256-1ErCXyDS7IRND+ErmXFzpJnr1xW59oMMOCESjbScOqE="
   },
-  "com/android/tools/build#builder/8.8.0": {
-   "jar": "sha256-Av1WaoDzdfqnZKibAzRdO16KcNDO0Zk1fsuGN07UE6U=",
-   "module": "sha256-yYmNJ9/l+R9LVtV02K2mW8WHUW+d7PyQLPcBe2E9AJ0=",
-   "pom": "sha256-CrqTy/5KfxZvc6tjzhIcoYsMp/UYKYWv1XTjbEJmv8Q="
+  "com/android/tools/build#builder/8.8.1": {
+   "jar": "sha256-xwLUUgnnVJNqPV+kglGejoEeAbNZ5iTSByGKIEPNS7Y=",
+   "module": "sha256-ebBJ2wvjbVb4tRjXHydgwmQat/xBezYj9qElArRfuU4=",
+   "pom": "sha256-n9INrV5C5Gq9MUYVkMntI6Nre6GZORCTZMKPjNwolb0="
   },
   "com/android/tools/build#bundletool/1.17.2": {
    "jar": "sha256-FmhVy4HhDyMoopMQBvSAH0Itj03l1xfsD38W/CBJoIk=",
    "pom": "sha256-80LQa1GA5uq6B2oqGKjn/Waum18EiWSvtu9CoCP6N1I="
   },
-  "com/android/tools/build#gradle-api/8.8.0": {
-   "jar": "sha256-7+yJ/SBRsZW2j/dRUNLNGnqBfCKs9kxgWr+eJ6QFkPM=",
-   "module": "sha256-rEU1ATiiIQryVcuu6M37nTqn2DO0VGc4w28gsWE2ux4=",
-   "pom": "sha256-/oje8aSXSLf/Qd8hlR/lTj3RZp41Vfo9PrzMPsyQHNI="
+  "com/android/tools/build#gradle-api/8.8.1": {
+   "jar": "sha256-t96pHWDcIBQH4bcF1xostLYaHYVodlyjN/mIVtE4N0o=",
+   "module": "sha256-U0FKGk90cpQ6pIxbEB4oJxjvuwvXHIInSooxKg4RP1M=",
+   "pom": "sha256-NciecI+JhPdot/asP5ac4eE/U7Qw/zpNCzmwyOmMCrc="
   },
-  "com/android/tools/build#gradle-settings-api/8.8.0": {
-   "jar": "sha256-BZ3KSLQh2cHr4NrNbwqmIIHAodOFcBCnkSsF9DigVAs=",
-   "module": "sha256-5KioPI96QELtTU3/dUDeSyP3+8uJC3Jd4ONRWYMya3s=",
-   "pom": "sha256-0vlR+vagiI1DkgixLXmO03w99LSEMGxLuGX8h+2fADA="
+  "com/android/tools/build#gradle-settings-api/8.8.1": {
+   "jar": "sha256-cLUGWYkDeh1ZN33jainPvxbUiYgas5GuH+r/tl8kJbo=",
+   "module": "sha256-XGbZ2WN//FsRb/5Gh4f2MSiobvRJT7pOY7Q1nrpHCIE=",
+   "pom": "sha256-IDrPuex0NFDAjQN9GaF+UV3UjhYYmiMBxPEsOTthAkc="
   },
-  "com/android/tools/build#gradle/8.8.0": {
-   "jar": "sha256-Qao6gTxD25c0NkYSKg8aVr/p4RliZhrbs8bt9cAu3zw=",
-   "module": "sha256-MjzmXTGoWK5gMssL5qlbbJBOT4EIwq+E4Qs3CmYhzUk=",
-   "pom": "sha256-5s/9sI+zN1J1PWbtEkOuYJjtHeIkTpx5zT8sZJqdaD4="
+  "com/android/tools/build#gradle/8.8.1": {
+   "jar": "sha256-saBLIs2Gt8jnLq1Xm0Pg4vHqj2ZteqVGwGJy7gx31BE=",
+   "module": "sha256-/nMexZxNlAJnum3O8crNsN/L4IYVY2YYNSAeO5gaPGQ=",
+   "pom": "sha256-GE6RX+XBg9MhulLA6nQQ2xweC7CacGFx6txt2z1xFG0="
   },
-  "com/android/tools/build#manifest-merger/31.8.0": {
-   "jar": "sha256-u+4UcnAgQEBNnoAOv5qohMZx/ekl5OLvO95FrPW3mr0=",
-   "module": "sha256-MamGD2lNK59UVYKVr30tn9qKsmv+hJbX2sqUBP44ch8=",
-   "pom": "sha256-ay4p0TatKTj7w7j7XrQdfifi61rIjhcAGMWuopR3PaQ="
+  "com/android/tools/build#manifest-merger/31.8.1": {
+   "jar": "sha256-WR6ZdakfXo6BhqYB+ZKu+50GpfJx7XPRjy/jwcTXhJc=",
+   "module": "sha256-xvDfUicEX/YTB/50mt15fQjQ01ww9fUlI8+qhJy6CWo=",
+   "pom": "sha256-P7u+acntYnKjtGP4llUBHLw/seSlyHzlYIt3tZkTTNo="
   },
   "com/android/tools/build#transform-api/2.0.0-deprecated-use-gradle-api": {
    "jar": "sha256-TeSj0F4cU0wtueRYi/NAgrsr0jLYq7lyfEMCkM4iV0A=",
@@ -902,61 +902,61 @@
    "module": "sha256-NsJVdrGZk982AXBSjMYrckbDd3bWFYFUpnzfj8LVjhM=",
    "pom": "sha256-M7F/OWmJQEpJF0dIVpvI7fTjmmKkKjXOk9ylwOS6CEI="
   },
-  "com/android/tools/ddms#ddmlib/31.8.0": {
+  "com/android/tools/ddms#ddmlib/31.8.1": {
    "jar": "sha256-qxKI5uwQejd8uqPQxVgWD/+lgT9fJjwk3jJwpetzqpg=",
-   "pom": "sha256-qNKnwIvjfPZftAr9YXOgNxGYWc/xxEqUlLtv/Tu9Hjo="
+   "pom": "sha256-MI4y5se+dcVNAcAhGcouGwpTEgFhHRUwctrMyh9p8Vs="
   },
-  "com/android/tools/layoutlib#layoutlib-api/31.8.0": {
+  "com/android/tools/layoutlib#layoutlib-api/31.8.1": {
    "jar": "sha256-WlNmJ0cFQdG38fQaxvBq31Jp9lbtOqsj+QmqAgikc48=",
-   "pom": "sha256-U0BO8hVT2bx80THGWmMhlwrdaOiwN+c3tweUzVjvz9U="
+   "pom": "sha256-2as6GaDp7m1FZ3dLHVLf2F7Lb90FvpHHRSnadVTxLRE="
   },
-  "com/android/tools/lint#lint-model/31.8.0": {
+  "com/android/tools/lint#lint-model/31.8.1": {
    "jar": "sha256-RN9TaHvhiR2GpSTVixunSp0GbMEyRds32XOe0Uhy8U0=",
-   "pom": "sha256-SicHUKL68bHO7cMNBojbV36Y+3CMC/cut4UVckTI43U="
+   "pom": "sha256-wGFJ4v/9aXxTNeLFuNxayD3KoHgSeFGOs9w5n2eETAs="
   },
-  "com/android/tools/lint#lint-typedef-remover/31.8.0": {
+  "com/android/tools/lint#lint-typedef-remover/31.8.1": {
    "jar": "sha256-W09IUhXKTYbvIxn8OYtfIlHmL1RGvF/Q4AZTZI3d4xg=",
-   "pom": "sha256-3Ye0nxN0O+Nw7/BPtMuPbq2KJGZbR+CkK1aejmDqERw="
+   "pom": "sha256-5W1Q8sBUBXkzYu33Z/4xxuBRqRC3J8peZVGDoCW0WuE="
   },
-  "com/android/tools/utp#android-device-provider-ddmlib-proto/31.8.0": {
+  "com/android/tools/utp#android-device-provider-ddmlib-proto/31.8.1": {
    "jar": "sha256-2p8/Pa4mVEyQZoVJWEdl1YVKh8Ql0s/ld80002AOoJc=",
-   "pom": "sha256-jnNVJ4NRc3iVK8BLyvrjREO17AH1rOCFcXKeBecv/mE="
+   "pom": "sha256-NPInkuExGclVKHGKQ2ZAmToP6Y2kMetzMSWbidm9grU="
   },
-  "com/android/tools/utp#android-device-provider-gradle-proto/31.8.0": {
+  "com/android/tools/utp#android-device-provider-gradle-proto/31.8.1": {
    "jar": "sha256-rSNCux1vlVY0AKMiST6hwinLk985RPEmG3OZ9xhJQEk=",
-   "pom": "sha256-CYeOjFfmBtUp1gYCp0JY6iosAzQvf7NbqHJjlvMG7hA="
+   "pom": "sha256-2I0Q31txKAdZCZOzeSCIVAf6I+6Px5XjsRh0Kehwflk="
   },
-  "com/android/tools/utp#android-device-provider-profile-proto/31.8.0": {
+  "com/android/tools/utp#android-device-provider-profile-proto/31.8.1": {
    "jar": "sha256-ENEAztXQg3FMHGi7uxC7N16FRvkqsOQhnA5KX/KYEV4=",
-   "pom": "sha256-0JAywtBF2yFtqYaxNwqhUKBPCtlNUGGtH+vNd3ZqhGY="
+   "pom": "sha256-1so9AMELPuHXLcaLfHaH22+qtFaZMGpX8LZDDhFFS/E="
   },
-  "com/android/tools/utp#android-test-plugin-host-additional-test-output-proto/31.8.0": {
+  "com/android/tools/utp#android-test-plugin-host-additional-test-output-proto/31.8.1": {
    "jar": "sha256-OEUGlN5jKMLEy6aW+cBOzdXOaVI1X2jDoi+VQdHWVG8=",
-   "pom": "sha256-ZwQ/JnyojzPK4iUnsZbTZSZI9S2HAyyXY/Ihk0z/n0c="
+   "pom": "sha256-CUtON8+YiI4hUJeUuf4TeLLV5ky8vTqqC6KH6rBjxaQ="
   },
-  "com/android/tools/utp#android-test-plugin-host-apk-installer-proto/31.8.0": {
+  "com/android/tools/utp#android-test-plugin-host-apk-installer-proto/31.8.1": {
    "jar": "sha256-VD62yNcrLtdFH46TnV2AiQVm8UvCa335yDR1BrJY164=",
-   "pom": "sha256-jkIHhklZ9W3FT25Utt2p/qYNs2ms4RnJZabP8Hk1MSs="
+   "pom": "sha256-6fnwQTAB25v6rAJSJGp5w14h2LxdtaxLumPwxnFZenQ="
   },
-  "com/android/tools/utp#android-test-plugin-host-coverage-proto/31.8.0": {
+  "com/android/tools/utp#android-test-plugin-host-coverage-proto/31.8.1": {
    "jar": "sha256-77TXAUqqc1UkagfC5DeiIx+yUlQP8bzmhyyI3I2onRI=",
-   "pom": "sha256-D0LV++wbzKjd8d08M1xWt5jF0ldcg0u87tEZINuwZ+c="
+   "pom": "sha256-Gx7bBfauiggCCL+TDvaCkOqWB1GLKEfc7J9ebb7dEJE="
   },
-  "com/android/tools/utp#android-test-plugin-host-emulator-control-proto/31.8.0": {
+  "com/android/tools/utp#android-test-plugin-host-emulator-control-proto/31.8.1": {
    "jar": "sha256-rt7F7EYn2JjMzfQtgDjbIOukSVdTxT0bCzeHNEkcr18=",
-   "pom": "sha256-RLr7+P7N6RiIsHv5SPoXlgpPErIQTWkegmPMBMgxzfc="
+   "pom": "sha256-MeOorXh/ZKxexRpn4IWpU49kTp6gh1Lg1alJEpbQ6tU="
   },
-  "com/android/tools/utp#android-test-plugin-host-logcat-proto/31.8.0": {
+  "com/android/tools/utp#android-test-plugin-host-logcat-proto/31.8.1": {
    "jar": "sha256-kSkCS9jjg1O8o+sm39jjYo4FjVfW6dhFH/w18BZ1HmM=",
-   "pom": "sha256-OD7ITDO07vcGWEoY6T1f7ZjSltcrDOHY2rKyrRxHeLg="
+   "pom": "sha256-DuP0vNLJtQ18Yjk1NVoJ7xEnHq3b0nEqs9Z1Snpiwwc="
   },
-  "com/android/tools/utp#android-test-plugin-host-retention-proto/31.8.0": {
+  "com/android/tools/utp#android-test-plugin-host-retention-proto/31.8.1": {
    "jar": "sha256-PbjtOO9JtpTK6kZq4i47Ns7clVezWJ0OB8DN2DKUWRw=",
-   "pom": "sha256-9DJUnQRDcqRaMsM5vG3QqgDqyGWAAHGnKiCen2ugcoU="
+   "pom": "sha256-XF9I/rA3rFj+oFdcWYc8AsWFpCEXbv2tnKs/qDnNFIc="
   },
-  "com/android/tools/utp#android-test-plugin-result-listener-gradle-proto/31.8.0": {
+  "com/android/tools/utp#android-test-plugin-result-listener-gradle-proto/31.8.1": {
    "jar": "sha256-y99xvKYOFMMOeyz0uQ8PCj6ME498rdh0sNnArgguAnQ=",
-   "pom": "sha256-Xah95xty14p8cGehnfkYxNLUSx56czDFO60Y2VOTBvY="
+   "pom": "sha256-LZVsbEkGz/Mwgjv6SREDfuNVd0R0UFttT9gZ+9CNRm8="
   },
   "com/google/android/datatransport#transport-api/3.0.0": {
    "pom": "sha256-FTe+vUTaLrfjvnP8QlnhEW8qaKUwX0/iPGzqmm+E95E="
@@ -1139,8 +1139,8 @@
   "app/cash/sqldelight#app.cash.sqldelight.gradle.plugin/2.0.2": {
    "pom": "sha256-xI4eHTquSFcUqPmVqfwmIE3v0FJXhyJaRotJQfOPKwk="
   },
-  "com/codingfeline/buildkonfig#com.codingfeline.buildkonfig.gradle.plugin/0.15.2": {
-   "pom": "sha256-F3kkJXLMRPmjf4eyJdjrpkK7bA8lwk81I7veJ2STJOs="
+  "com/codingfeline/buildkonfig#com.codingfeline.buildkonfig.gradle.plugin/0.17.0": {
+   "pom": "sha256-Wh5g9jtinFLTWrF1jlOZou7Uei9tyJQa96riTjgKZpA="
   },
   "com/github/ben-manes#gradle-versions-plugin/0.52.0": {
    "jar": "sha256-zuihUdLgvp86hcouXYeg2lyRpIHt8bx/e1e1Ywj9PA0=",
@@ -1164,8 +1164,8 @@
    "jar": "sha256-05mSkYVd5JXJTHQ3YbirUXbP6r4oGlqw2OjUUyb9cD4=",
    "pom": "sha256-r97W5qaQ+/OtSuZa2jl/CpCl9jCzA9G3QbnJeSb91N4="
   },
-  "com/google/devtools/ksp#com.google.devtools.ksp.gradle.plugin/2.1.10-1.0.29": {
-   "pom": "sha256-qgsn7cVev2RuPhYSjnUibP0E5YA1iHYz7boHlwb+bdk="
+  "com/google/devtools/ksp#com.google.devtools.ksp.gradle.plugin/2.1.10-1.0.30": {
+   "pom": "sha256-PFsB6XyUVLanCVEifpq2Vu0yV+OYeJOnFmpT4jEhNZo="
   },
   "nl/littlerobots/version-catalog-update#nl.littlerobots.version-catalog-update.gradle.plugin/0.8.5": {
    "pom": "sha256-a+z8hpHftExSYVqCqWeS8TQBpXXleMkBkR1/qjMPgoo="
@@ -1443,50 +1443,50 @@
    "module": "sha256-C+NP0WFkuTMQCcBF1VlfBIqDqmT6LRg5/GBCxjMnOUA=",
    "pom": "sha256-k8I6G7hTuF3avBu5Vc8bd+utprVbBboXoU7srSWS8iM="
   },
-  "co/touchlab#stately-common-jvm/2.0.6": {
-   "jar": "sha256-Q3FhbBywfbKHkvzneGUIyFoD5iVKbW3s83wGf0X+xGY=",
-   "module": "sha256-+hlr/XQx/LUc1j1AZqbyUT+2f8XtmhRMQN+b8ghL3tQ=",
-   "pom": "sha256-r7I+UtZId+e/3nQiwyYojq4Yk78LTRFQzJmgvmzZZWk="
+  "co/touchlab#stately-common-jvm/2.1.0": {
+   "jar": "sha256-rc7T7i/7YwnVIhFAiuq0tJNKykh7+DeEttVmldDM/vk=",
+   "module": "sha256-YJS2xMuXA5JCw/EIMH79GzPs820C0K+0fFrOkrSzw9k=",
+   "pom": "sha256-4ISMJiYA1vwAs8yGb8gOEIaLtw3+v04z8j4Jz9AZzRQ="
   },
-  "co/touchlab#stately-common/2.0.6": {
-   "module": "sha256-4TBhG0KqE15Zem2fFgZzqik3ufWljOLEaQYZQo4v7K0=",
-   "pom": "sha256-+pE++fXE7JInUYP39NAXFu7uSIKYef53492/32V3ZoY="
+  "co/touchlab#stately-common/2.1.0": {
+   "module": "sha256-/oMWdYjY6aCDNdle6mvygMCDB/1pqenOFsd0YS1Kup0=",
+   "pom": "sha256-H6pUlNYJlHka+DKTatycqjVrUz8mZdaAzYF8nCZ8EaQ="
   },
-  "co/touchlab#stately-concurrency-jvm/2.0.6": {
-   "jar": "sha256-xXzbbhXYgkYbZMLTW+5HStX2u2n292NYsAMbjpdifMU=",
-   "module": "sha256-n0VLzay0uQBBPuzIjvnxynJaJf5WgxZ195hTywqesxc=",
-   "pom": "sha256-Sn16ELtB2tpniuJG9su7Zq+TkEEA4VA+L+ejydzS4Zw="
+  "co/touchlab#stately-concurrency-jvm/2.1.0": {
+   "jar": "sha256-hnOWdYkvscF9a9NtBTR+if8xOVdCG7AaRadDzndOjik=",
+   "module": "sha256-D6llZC4JLY+zolZcFCgQBFrzO3twXmXE7XGoGKxrB8U=",
+   "pom": "sha256-P1Zua2KFRGWBF0Ec2/FArsibPmuRM6fzHLC2Y97CKbQ="
   },
-  "co/touchlab#stately-concurrency/2.0.6": {
-   "module": "sha256-IlN5jSsDf4/hgTUWU7fNF1k4fs1pF5rMUNn0B4A/64s=",
-   "pom": "sha256-L5e3PLF1pEI0TLUmCdQ75sPOwnzOpyekuBs49H+kbDg="
+  "co/touchlab#stately-concurrency/2.1.0": {
+   "module": "sha256-El5bZc1Vi4mhXnZF/6zCbBvMBuQdrw45XdMKcJKo2Xw=",
+   "pom": "sha256-77jL8SXaldDjBfhpMKO0N5Ny3PtcWdnM6ZfN4M0yQVo="
   },
-  "co/touchlab#stately-iso-collections-jvm/2.0.6": {
-   "jar": "sha256-aKkZ/J2/oktsrFhjshOW/7ffEnh12vq3ryoSjopioMw=",
-   "module": "sha256-u8Mu9KdP3TPweAUiVO9FqjWAYzOXTRe9H2GcTwPxOQg=",
-   "pom": "sha256-eC+QSVS1Y/frqCKTip143yiXs7TOjqGnEXoSGGS2908="
+  "co/touchlab#stately-iso-collections-jvm/2.1.0": {
+   "jar": "sha256-noKqT7wxeF0yliwE+nCjwxDhC0tjxaFWBtFkr+cZhLA=",
+   "module": "sha256-QhqOq7ZqBwiPx3CY6F7vpXWK/gwDGYUO7bV+rBWuGSw=",
+   "pom": "sha256-5ItiuiCyFDX8BFbGDiGJfAVplrcT9PsjG8+ozcxYIpU="
   },
-  "co/touchlab#stately-iso-collections/2.0.6": {
-   "module": "sha256-ETzGK0QvuqWuTgE0XKB7kkrduB1lV+kRPK75626mqJg=",
-   "pom": "sha256-RWGrInkZJhvKXhvRjTg6z2Cc33QrL/ZKd9V4ZcfcgG8="
+  "co/touchlab#stately-iso-collections/2.1.0": {
+   "module": "sha256-bbO4mkUSy56T/NVZL4jTe8ym5HVNrRR0owrLC6XTCLk=",
+   "pom": "sha256-vvGboPQo1pCz1o/ZJ7Z0fDILnmtIdOQ9+0bTWH65DmI="
   },
-  "co/touchlab#stately-isolate-jvm/2.0.6": {
-   "jar": "sha256-Nd+Ir0/y9ijTEE+HjzW+nWeIOt/aAlPAqPqoAg7oR24=",
-   "module": "sha256-FpS5qcKiwABTlwyPj3Z0B6QmMECYvOipQXpb0z8ZRBc=",
-   "pom": "sha256-P9K8Y/hXtMZItUEXTtpEiM8gB4Bff1gVL4c9kpqthcw="
+  "co/touchlab#stately-isolate-jvm/2.1.0": {
+   "jar": "sha256-ZV9oCPf9XdtiV6TU5prNxF/zhq6q3bw/XmSS0VjzsGk=",
+   "module": "sha256-T9BmNwJBF6vpW1Ugog7JNi0jIO40MkhKXUOuS77SG+w=",
+   "pom": "sha256-nyuNKaa5V8hHfqrhrVgniP6Qnj6k7QNqInVlNLGsL2o="
   },
-  "co/touchlab#stately-isolate/2.0.6": {
-   "module": "sha256-mP9TRt17W1RRZDr0RuyFE17sumyTm9oPllyl9wmQsDQ=",
-   "pom": "sha256-XdonbH97NgTwlX/MWuUvrL0h1TAtlANV5FF25CrBerw="
+  "co/touchlab#stately-isolate/2.1.0": {
+   "module": "sha256-ZgfswfI/Ha8/sgAYqATMS1VxQxFx/K5uo7IdyAwIC0Y=",
+   "pom": "sha256-UPqXBxobLVw6KjKTAJ3xacXu8tl2AFeGAX49OyEAMRM="
   },
-  "co/touchlab#stately-strict-jvm/2.0.6": {
-   "jar": "sha256-cM/Ua0UA8Z6fF7hakUCrQC9c8S1RAtLVbBNPp2vtpHw=",
-   "module": "sha256-3dQ2UrC12fnIuNPe+e1XZ9OaNKWvQ74o4MQ46Ohsrvk=",
-   "pom": "sha256-poFWwpzfT/g8rvcucNWk0oSDVxYdNwbJnz3OceVgEbQ="
+  "co/touchlab#stately-strict-jvm/2.1.0": {
+   "jar": "sha256-WBBw2ygCy62B9ubi2dJJSDVEMVOzFEWNU6pDxoJgyfo=",
+   "module": "sha256-kqvZ5gAGmEz0eQqvhMedDzhChuMm7ODzkh9pPNoIm5Q=",
+   "pom": "sha256-erZPXDxtRt2hKlno4RY+DEpYooljd8X1olZVhhC+Aak="
   },
-  "co/touchlab#stately-strict/2.0.6": {
-   "module": "sha256-TyxtwTMLI7F5yQS56cxGPAip+d0LOXKawSy9I8at6f8=",
-   "pom": "sha256-A9TEJqxQFp4ofkJnI97GkZOI2npXJF605qNVeWsvswE="
+  "co/touchlab#stately-strict/2.1.0": {
+   "module": "sha256-x5MXricP6pt1sugRZxQjoG+C+ogkTPlG/3lZhbTwtwE=",
+   "pom": "sha256-FsSmQjGZoCtg7Q7PuzyvcImUdcO5ODT9Oyi4Bj6pb0A="
   },
   "com/alecstrong/sql/psi#core/0.4.9": {
    "jar": "sha256-oQY2Xymv+JgfU9Fq1Iz5LZxYYz8ryXCMZ7TeB2FFGf0=",
@@ -1503,18 +1503,18 @@
    "module": "sha256-k2oti84PhNoYUA9OEZSIuTEG26qDuEYv6Za80OHDixY=",
    "pom": "sha256-JGNEFwtRO4Acz4EiNNThMkoPbtKoHpCqYYkTtmucwXM="
   },
-  "com/codingfeline/buildkonfig#buildkonfig-compiler/0.15.2": {
-   "jar": "sha256-pWe13ZsQbiz9e7FpIMIc7WffVyS5mI4Ll3nZcxpe4iw=",
-   "module": "sha256-JIk7lkBZVxciX7ztdS8K4mIFY8Nb9d/bg4eS1pELCcY=",
-   "pom": "sha256-XZUXbMSo57V0B1XBT6jfypw9P7KDE1+tTP2ornZeRVQ="
+  "com/codingfeline/buildkonfig#buildkonfig-compiler/0.17.0": {
+   "jar": "sha256-cqDoRwble/Fkm/ys7wcMAiFTslEhorv31ooqgG8Yw70=",
+   "module": "sha256-wh7EBy7zSGzUJ8yAvIit6JS+gtOStjJqTCuZiscXdWc=",
+   "pom": "sha256-mCdNBArwLmjHtMWNxfDIxfb9rQ+Wx/YPGDXzwpCvSas="
   },
-  "com/codingfeline/buildkonfig#buildkonfig-gradle-plugin/0.15.2": {
-   "jar": "sha256-OWz0t41V28KD9W3xbcHv6cAOOA4IvKn+5shT4Rgs++Y=",
-   "module": "sha256-pI48JfhJaH1oB8bXc6yjnfHx4ZI7IIeRu63ZeJGsAn8=",
-   "pom": "sha256-R2v7e7qsjS46aOKcpEvKl/+IgdcCeDY676wD7FtP/KU="
+  "com/codingfeline/buildkonfig#buildkonfig-gradle-plugin/0.17.0": {
+   "jar": "sha256-mAULkNRtzUWNDwNVGYJf5H1AzSXu03rPZYE4rLCQhwQ=",
+   "module": "sha256-k7FCaVLHjJ2UZTjdncbBI3aYnDD7VMuoXca2JWMLd0I=",
+   "pom": "sha256-eP8UhFtXxpZyKXm4yyZC0s3Nce/ZYXxT/q9e1Iqhq+M="
   },
-  "com/codingfeline/buildkonfig#com.codingfeline.buildkonfig.gradle.plugin/0.15.2": {
-   "pom": "sha256-zgQg1Y0sxRVNhFTfXeTf0SzHNYfvyga73cqqdzYkvgk="
+  "com/codingfeline/buildkonfig#com.codingfeline.buildkonfig.gradle.plugin/0.17.0": {
+   "pom": "sha256-AGagO6gkwIGsVe8PPFSihcO8IBfy03rXwokbm6Mb82g="
   },
   "com/fasterxml#oss-parent/28": {
    "pom": "sha256-xMNp42uIIK0m0ubHD/RK2Z76/hk5ml0ReOnqgvTS/Tg="
@@ -1567,25 +1567,25 @@
    "jar": "sha256-itPGjp7/+xCsh/+LxYmt9ksEpynFGUwHnv0GQ2B/1yo=",
    "pom": "sha256-Ac0LjPRGoe4kVuyeg8Q11gRH0G6fVJBMTm/sCPfO8qw="
   },
-  "com/github/skydoves#landscapist-android/2.4.6": {
-   "module": "sha256-Hm0v9+XNL2n4S1GgapSz6ilXxUQn8s/TClTJyQPTuEk=",
-   "pom": "sha256-wyavf7EBYCpFM+3ATwupx9QwIDAMPQ842dGU9/YATkY="
+  "com/github/skydoves#landscapist-android/2.4.7": {
+   "module": "sha256-H1spO9JcNneOgxvsjYehy6OpKVl1wg7kXU3Hq0WKrM0=",
+   "pom": "sha256-X9rVzBkKIIadAnQRm88KhsQFIhLhCDDhDzzg5YoB3Wg="
   },
-  "com/github/skydoves#landscapist-glide/2.4.6": {
-   "module": "sha256-tTFixlv+v84WDbKstTK9VtkqO2Qcuk1c7yAu5UyAEI0=",
-   "pom": "sha256-38vzkobO9DIXL1f0f7moyOGOQTKLma/dgYI1VoEUlpI="
+  "com/github/skydoves#landscapist-glide/2.4.7": {
+   "module": "sha256-39z82SrvZdwkYafD2P7N92wjvPmwJLEPqWNmz6TaqD8=",
+   "pom": "sha256-/1tiUzuJglzdIjtNm0RAhDkAZl+Nb3raEh1w4YzopUk="
   },
-  "com/github/skydoves#landscapist-placeholder-android/2.4.6": {
-   "module": "sha256-JV7Dm8+eGBPFarUqLa23xcH/FZGjOpOAZ6oG7o1CU+c=",
-   "pom": "sha256-Okq1eCgy2UwE0NJHdFn7WCijoIQqx5TPLmCc3+py/zs="
+  "com/github/skydoves#landscapist-placeholder-android/2.4.7": {
+   "module": "sha256-nbDM8v42nTyEpoUGvKA0DictvtC2M6XGQFMU+tMR8oI=",
+   "pom": "sha256-hvTXGTMZkVKzL23sz5C2eti2ndlpBkA1RqAEPcUYqmw="
   },
-  "com/github/skydoves#landscapist-placeholder/2.4.6": {
-   "module": "sha256-OPpfzwAtN69/7tyBZCuaIJY4VigdPf1/OT3h/jMa5qM=",
-   "pom": "sha256-gDYtwsLlHj62Aw7ZZprifEXfmJ7c9Ys9MMmOXwTd0bg="
+  "com/github/skydoves#landscapist-placeholder/2.4.7": {
+   "module": "sha256-jotqDFNm7mUFT+MOKW+cRWu9/+79SPDWfkg3q66TUKo=",
+   "pom": "sha256-vgN0tRq1vWzDDEPVnIAtRayqbRsRg0RWBISVVbIRNl8="
   },
-  "com/github/skydoves#landscapist/2.4.6": {
-   "module": "sha256-98tTqi16sIVQNCybxbT7PdCnWWtfxkF+VppaiEEK+xg=",
-   "pom": "sha256-iv9od6CRhQazG3Z6uKDGwjUgBub4bF30QpJ5c2Pl/Yo="
+  "com/github/skydoves#landscapist/2.4.7": {
+   "module": "sha256-qwk0ZQ8WAVJXzVbmWP0VVxA/+9Zwv0MnhhcDyNIyEEk=",
+   "pom": "sha256-gLU/CR+Dz+a/4+VgzbL4xmh/oFHjn5J5XFXyq2X8hyQ="
   },
   "com/google/accompanist#accompanist-drawablepainter/0.36.0": {
    "module": "sha256-LR2pP7TwcbJ3xHuLD439Ie53v7BUsWpWeT/xjThB2A8=",
@@ -1647,32 +1647,32 @@
    "jar": "sha256-8d0j+K40qOkTZnI5kerQ1kmdGj6RY85VDCALAtdqhys=",
    "pom": "sha256-JlupWajhPDoGEz8EtTkWnBAY2v/U0z9TxFOrTLOG9XA="
   },
-  "com/google/devtools/ksp#com.google.devtools.ksp.gradle.plugin/2.1.10-1.0.29": {
-   "pom": "sha256-qgsn7cVev2RuPhYSjnUibP0E5YA1iHYz7boHlwb+bdk="
+  "com/google/devtools/ksp#com.google.devtools.ksp.gradle.plugin/2.1.10-1.0.30": {
+   "pom": "sha256-PFsB6XyUVLanCVEifpq2Vu0yV+OYeJOnFmpT4jEhNZo="
   },
   "com/google/devtools/ksp#symbol-processing-api/1.9.23-1.0.19": {
    "jar": "sha256-vuN5tEleLbL6L56WQysQzr9WCo5udUnVen8oIst6Jfw=",
    "module": "sha256-aT0JqlhIGPS2yK2oI6VLDLK8sITgWgX+WqaA9YlD9G4=",
    "pom": "sha256-Oup3dI9mum/DvGrSjD07+lnt9jMyAYlGCrcIWx88KXM="
   },
-  "com/google/devtools/ksp#symbol-processing-api/2.1.10-1.0.29": {
-   "jar": "sha256-6EUYPUXORltndjxrnrLvjDjeWxiJvnqUAGsTyNiXAlo=",
-   "module": "sha256-wXsVyLTpPlCbY7JlCuVD2ShKC2mVo30dbEC3mpCRkAk=",
-   "pom": "sha256-gS90H2/AbyvUC0v3eJ7mDhHvgf+3UIS2J5TysdNzruI="
+  "com/google/devtools/ksp#symbol-processing-api/2.1.10-1.0.30": {
+   "jar": "sha256-/N22lX2oD+9V3QXK8KjTM9G2P7dAy25LIgl8j7tmoDY=",
+   "module": "sha256-rHxchRb/f9xljGTl4X9QGhc9OcHrCfK4jSF8h1Lr42M=",
+   "pom": "sha256-xeeX3AGTsfKxhMgmzzDqGor//aTXNqoeYk+vujfbSyg="
   },
-  "com/google/devtools/ksp#symbol-processing-common-deps/2.1.10-1.0.29": {
-   "jar": "sha256-J5VI93U9YcbbHLtUPvh2G6YGRDayXmw2d/g3uDaWZXg=",
-   "module": "sha256-dTlGy5+fo33oSYwawYEz80EUc8kJDTJGN3cx1F34Iao=",
-   "pom": "sha256-eY9f6QjZZnzoc35/Gnkt0zJJz3GO2mi15qz7Lh9ucvY="
+  "com/google/devtools/ksp#symbol-processing-common-deps/2.1.10-1.0.30": {
+   "jar": "sha256-fQfYoqzAzCjuR4d15Z4KH9ih1bQ/0XHtiPdL9kQkPJk=",
+   "module": "sha256-XayMfp8AsNvCua56A4MdPpQh2g2Ry1OH+8UCyjpGdAw=",
+   "pom": "sha256-coltfly0oQywh4qxP/7qdCFwrA0Awgt1RpNE5ipvlK4="
   },
-  "com/google/devtools/ksp#symbol-processing-gradle-plugin/2.1.10-1.0.29": {
-   "jar": "sha256-dzdXtNy7kAA1lTZhy/uratBLpfh7O1Nn3IEYK9JN0K0=",
-   "module": "sha256-UfxFRsIJoztyCbNUfKzp9dHNBgA2K4AtyaEV5Dosk3s=",
-   "pom": "sha256-AaPcEHSlVLhtnSrfGolqTM5Jj/tBmdbFPKsfUoXgMlU="
+  "com/google/devtools/ksp#symbol-processing-gradle-plugin/2.1.10-1.0.30": {
+   "jar": "sha256-M9dMmfpAiywTZBAS0Dtp5UEzf1hIyTsUfXLOReNtlnk=",
+   "module": "sha256-nFF+Gn4uaMX1X+5rD+NA/oulg8fjJuxWUToZqw7SuUQ=",
+   "pom": "sha256-KVPkgRfbNxNMuaRd8ME9ktV8DOk7XYY663artpf1Fog="
   },
-  "com/google/devtools/ksp#symbol-processing/2.1.10-1.0.29": {
-   "jar": "sha256-VsQahZXQVhdwynqg3H3goJW2VbgpKl4asCzH3tRyfP0=",
-   "pom": "sha256-IBII0TNIq+I7x7YZTggbQnBWz4yYqQesv2SXfzA52/c="
+  "com/google/devtools/ksp#symbol-processing/2.1.10-1.0.30": {
+   "jar": "sha256-PKI4CTdA3sCbXLXFzbrCkSyPP64R1Y1slBCx+So4d3Y=",
+   "pom": "sha256-oUqC9ER6aP+C5P4JEuEKxozZ09jhdnI7B1Qeo6CgzX4="
   },
   "com/google/errorprone#error_prone_annotations/2.11.0": {
    "pom": "sha256-AmHKAfLS6awq4uznXULFYyOzhfspS2vJQ/Yu9Okt3wg="
@@ -1864,18 +1864,18 @@
    "module": "sha256-oD1zFaTG1WtNUZVh4fmPaFpQL0gilGN6jC7Te/b91C0=",
    "pom": "sha256-h4x1iYdBvdiA7403aLPRK4P9Tzt25GHht5fIZ5gsoA8="
   },
-  "com/squareup#kotlinpoet-jvm/1.17.0": {
-   "jar": "sha256-MTPU9Iznd2amqMwuVV2JFk387703L0/0P4mn/tNYaRA=",
-   "module": "sha256-pDRbgzxsew6i8tyeAc9qmc/nL2chZajAA/FIKFYaeWY=",
-   "pom": "sha256-HEEbqzdRQX0ziGMe9tptORWlBdqReP7kh8bokmy/L10="
+  "com/squareup#kotlinpoet-jvm/2.0.0": {
+   "jar": "sha256-ZeLV4ceESGHRNGNWknkffbrICK2wYNpzKcGMS9iNKss=",
+   "module": "sha256-00uNSKfU64to5hGiPhK0+HHLmWOkZoOO4IFtiT7DuUA=",
+   "pom": "sha256-T3Q6EXspaaqkvf9zTr1T1gWXbMmOaefwZitFrbH7yu0="
   },
   "com/squareup#kotlinpoet/1.16.0": {
    "module": "sha256-AvPdM8OE9EQ4lqajsHcE/1axLf5eMqEOfqMmaueJT1M=",
    "pom": "sha256-yFb0sTRO8oA4x3rbK5fH3BxJggvQXbwc/WwUasuPPg0="
   },
-  "com/squareup#kotlinpoet/1.17.0": {
-   "module": "sha256-ZyhcxKgLPMedn4Gj41fQDEr3EpwEkNJCSKgs1aGBKOA=",
-   "pom": "sha256-V5cDmMARYvZ3D8Ax77UJe5s29kuHpiN0jYjzfCB34pw="
+  "com/squareup#kotlinpoet/2.0.0": {
+   "module": "sha256-uZBCyTTsx1JotnUEgJJ/8ZC3ljbOPq4ECauWn7xKbXI=",
+   "pom": "sha256-EMM0mmyFlXbluDpkqTnDfOzrvMRpv1wWatpaWQTjXDo="
   },
   "com/squareup/moshi#moshi-kotlin/1.12.0": {
    "jar": "sha256-HENsB8FZzRrwMrt5NRpIqY5/eBrIB8/4tXEamZtWZt8=",
@@ -1920,10 +1920,6 @@
    "module": "sha256-akesUDZOZZhFlAH7hvm2z832N7mzowRbHMM8v0xAghg=",
    "pom": "sha256-rrO3CiTBA+0MVFQfNfXFEdJ85gyuN2pZbX1lNpf4zJU="
   },
-  "com/squareup/okio#okio/3.9.1": {
-   "module": "sha256-m5C0J0pa1gLdV01tS0iQNmOy3ppgufw0AiSCk9hD4SE=",
-   "pom": "sha256-06DDd+epr8zbsCqrXgUNwhL/2pQNvUcOo5cSpDQt8I4="
-  },
   "com/sun/activation#all/1.2.0": {
    "pom": "sha256-HYUY46x1MqEE5Pe+d97zfJguUwcjxr2z1ncIzOKwwsQ="
   },
@@ -2070,26 +2066,26 @@
    "module": "sha256-jD8ePehOFcwUKb4ZlnBqMrMRs5GeINdZgxFQSQkyaPk=",
    "pom": "sha256-WMAz1/rb9gj20GhvBqOFmNTTR5uFnLUyBbMLK3bcAfA="
   },
-  "io/github/pdvrieze/xmlutil#core/0.90.2": {
-   "module": "sha256-h13of98HvSr9BM7PRgnTA8adxpnAJD2UPXuLR3WC5ec=",
-   "pom": "sha256-cZNkfkOFEPBfYeVd6cDcF9hHe4R3ndIyadDs6EIk1IA="
+  "io/github/pdvrieze/xmlutil#core/0.90.3": {
+   "module": "sha256-MT1veCK2YP4hgTx/+eloQrP8xUipGzKbpm/kDAB1hxA=",
+   "pom": "sha256-mYH9IzsAB8wqeEYzssjEGtSETnaTYl1TtEzVk589QaM="
   },
-  "io/github/pdvrieze/xmlutil#serialization/0.90.2": {
-   "module": "sha256-+Yzn81bcp0UrrS+E9ogdLQI1Y0b+V7FHZTOnPLU7860=",
-   "pom": "sha256-gW/FQKiUEdXSOCkpBj1bgVfrpgLKG0rS/y+hq2/4sYk="
+  "io/github/pdvrieze/xmlutil#serialization/0.90.3": {
+   "module": "sha256-qUVizFHRpuoaPbu8wZc5Ry6e+CnWRdIqesAZKa7CmRk=",
+   "pom": "sha256-h84UFNOg+6NU4J55+TphMo2gqlNuC7KpUwy8hsNwYQc="
   },
-  "io/github/reactivecircus/cache4k#cache4k-jvm/0.13.0": {
-   "jar": "sha256-jhGawjDyzFFVaPyo/o7q/TgvyPCTl6JHSqsY5JZidcs=",
-   "module": "sha256-xAp+p58OZDzqqnH0YEx6B7JKGMjyvgV/jCdCZ2bdB98=",
-   "pom": "sha256-Xdy5eUyWs7VlvwlDSk7mgQJdvTsBbCQMzhpmDgVdV9Y="
+  "io/github/reactivecircus/cache4k#cache4k-jvm/0.14.0": {
+   "jar": "sha256-AFawtCFJsLOuEFDFCmqddyw+66sPyIs6AOgHsqGgBms=",
+   "module": "sha256-xPewTXNix7g61pgLtO0AyhYTiS/9kZ3CexwtNeZRV+s=",
+   "pom": "sha256-xijqm3blZwxRnxf65AP64VG9YzRhUPstjs56KRUQvmo="
   },
-  "io/github/reactivecircus/cache4k#cache4k/0.13.0": {
-   "module": "sha256-AuZVeA7V4tOAb5cz0BHSdjJHmq0U0qSgJdcYLS8JrCQ=",
-   "pom": "sha256-61dZeDglVL0/dAt53+6c+Af9Oz1dxCG4xzAWtRQazSw="
+  "io/github/reactivecircus/cache4k#cache4k/0.14.0": {
+   "module": "sha256-0w1VvLHRtgjT13QBNIipFT8J4KUZpZzqiT2JWzRBtNM=",
+   "pom": "sha256-0rcanG8PxQPNnr5u5KjxEFcQI3CQOHxH0/Fnc7xSXfo="
   },
-  "io/github/willena#sqlite-jdbc/3.47.2.0": {
-   "jar": "sha256-ilHT+ZIA0yvvUTVdouRJB4x9zWXezrHMidpuyyqLTbA=",
-   "pom": "sha256-LZnlbzUzLfMQefultxVgfJr1LUMJ8W38LZlUkEa3J3c="
+  "io/github/willena#sqlite-jdbc/3.49.1.0": {
+   "jar": "sha256-fy8mouSmysbTc8MSdygk2h8uh7j2stXK0gTzr7dDObc=",
+   "pom": "sha256-/jizgkm7BJvMTt0/jXnhXxbfm65wkcmZ22VsCXO46QY="
   },
   "io/grpc#grpc-api/1.57.0": {
    "jar": "sha256-jSw4Qpn4Tuiqf2cPAOfLJrh+IxzzCRR0MHsyt2kQ9xw=",
@@ -2119,185 +2115,185 @@
    "jar": "sha256-bm7hQVOfoU2fpHn39RFgVUREPH4BHnjic8+UaKoYMGA=",
    "pom": "sha256-bURZSHxiHf8xUQqIgpBjYx6RXS3Md01xkoQYEW5ZqI0="
   },
-  "io/ktor#ktor-client-cio-jvm/3.0.0": {
-   "jar": "sha256-C+BPu8totNQEhT43DXXHqVqwkUmxPq8m9bQWAhs0bQQ=",
-   "module": "sha256-ypP35C2hTnq0db27+u6c1qddrxM3kLcJKMNVtUprdsQ=",
-   "pom": "sha256-KXVutf4U73dFHckAjV6EPXMEtM8JUm2aIDR8mwqvTr8="
+  "io/ktor#ktor-client-cio-jvm/3.0.3": {
+   "jar": "sha256-DTu/x2mCVL2T9SUirJuO2SWX1c+A6j/8DwyfI38zls4=",
+   "module": "sha256-FGu1o7iCLmKYoeZ607Es1jHxHMd+gNH8bxcx416yiPo=",
+   "pom": "sha256-5qQFDozbHMncjOhQjQS41aJoWhJc+2Lmp6cVJUraLeU="
   },
-  "io/ktor#ktor-client-cio/3.0.0": {
-   "module": "sha256-iudmnpXhbVcoZ74lGx6jkWg3X//6ksd/ETjRSk80GgY=",
-   "pom": "sha256-SzlUFp02r11bGgxSfgytL026K1PGyFdvRsZkTG6GZoo="
+  "io/ktor#ktor-client-cio/3.0.3": {
+   "module": "sha256-m3I4mZGM8E8C1X7/l6v9VIQmnrc4lnzgLi02an7F2RQ=",
+   "pom": "sha256-NW0vnqD9JQMz+y1zZXTP89ac32iL0sxySaKmw3y6PPI="
   },
-  "io/ktor#ktor-client-content-negotiation-jvm/3.1.0": {
-   "jar": "sha256-VSb+C0fISQmx5gSbtcJ3tnSip5dwN5y+5j3OGnvBsm8=",
-   "module": "sha256-kMR+ns8mqIFRONXzNdi15CYqzo2QTL8uV77aQDCPv+0=",
-   "pom": "sha256-7U6Qj1kRIQe8koJo7OK4ICb4TMtZwzI92z6hsR87WFQ="
+  "io/ktor#ktor-client-content-negotiation-jvm/3.1.1": {
+   "jar": "sha256-9fYVfyPmDpqiCpLSsbSW1A6gxQJeB8lveBKmBarupAM=",
+   "module": "sha256-SCZUx0znKxyZZCV1RpL2GwyxM4BLizYtuH26ka6y1xY=",
+   "pom": "sha256-ia79EEhHe0Pym1iWYkc26LQj+PRTk2bMkLaMSn8nA2M="
   },
-  "io/ktor#ktor-client-content-negotiation/3.1.0": {
+  "io/ktor#ktor-client-content-negotiation/3.1.1": {
    "jar": "sha256-fiokvhpkCN4pgoV1Rzi0yEMGY9MB/S2U8tUO4a1OyCQ=",
-   "module": "sha256-KiDCm1IW4owhZ/t1Siq1Bh74l3zEasusnyjhd6zm298=",
-   "pom": "sha256-HJuBXBrKFDknSTv4SGMFLircKcgUwcGGrjBDg4GZEtY="
-  },
-  "io/ktor#ktor-client-core-jvm/3.1.0": {
-   "jar": "sha256-9Ejei8R+/7TmyolFYZLB8hw+dewwNJoXA9ozijykTzM=",
-   "module": "sha256-/4H86vkqPW8c9imVp+XYG8iMeoO6X1a1u/s3+++W+vk=",
-   "pom": "sha256-iJlch9K14MOSFOumQJxuRj4vcIchfd+twcpVwcPM21g="
-  },
-  "io/ktor#ktor-client-core/3.1.0": {
-   "jar": "sha256-sfIlSQ+Pw1vwnT/i9xZQToP2OjitnsJb4NT+DJi6yCw=",
-   "module": "sha256-TXYnlnNUHAw0NQHrIiTQxUEu6RP2hbdZ0kDX4h6v/b4=",
-   "pom": "sha256-Ea4eu0C83tctLhqoXAAApTUKaxTkAy+1A388eVOhtqc="
-  },
-  "io/ktor#ktor-client-darwin/3.0.0": {
-   "module": "sha256-GXxqh0vyPTsH5HPIUnpG34WtfbRwQ6XC4uBga1rsJ3c=",
-   "pom": "sha256-5vYXKJXZezPLdShe5XWT7Jf3CMEptt0XSlEl0MAg6bM="
-  },
-  "io/ktor#ktor-client-logging-jvm/3.1.0": {
-   "jar": "sha256-MUYEPqwv7bA1nkSnrQDyfOUJizLamfxBGwOmrO01ktE=",
-   "module": "sha256-QrrjcmwF7iontiLSTGFRpzP+pvw+3A3IIizNmDCoNrA=",
-   "pom": "sha256-VvNwrs0R1Cvps7Us0U1/1t5lojz/l/HXWQ/5wxyHhsk="
-  },
-  "io/ktor#ktor-client-logging/3.1.0": {
-   "jar": "sha256-UN2kNIymlruuzKdXVW4y3Qx3tq3jAwqZ9JG4n1+rFFY=",
-   "module": "sha256-wBsI4Tl1awtDrbafzhW6fBPLe2oAotYJ1OfJXRw6TVs=",
-   "pom": "sha256-6DU/9BdXZnqTqUK4fqvcWAlrLMdHiiH6PlPKFpRxVKA="
-  },
-  "io/ktor#ktor-client-okhttp-jvm/3.1.0": {
-   "jar": "sha256-WCyY2WriuT0lu9/bi6E41crnHayPZ7U2K+Tk43agYAA=",
-   "module": "sha256-xhDWz/m1/kRnzNXjpbvjpYijn7mgKldswCCqG/5rGwY=",
-   "pom": "sha256-IU+6Ig0xLRoPsMpyUe7b/4Ibvta2/y9RrN5x2yz2sFk="
-  },
-  "io/ktor#ktor-client-okhttp/3.1.0": {
-   "module": "sha256-5de9cPQo9oWafDyk72XuiYkJh0unA349wdRGooF1Vo0=",
-   "pom": "sha256-EtL0zFp9ga8SsJNz5+biHjEi0dHEsuYUKMeCb7P2lOs="
-  },
-  "io/ktor#ktor-client-websockets-jvm/3.1.0": {
-   "jar": "sha256-/u1bX/FpqmsrKXpVIUphOHMjlwhsmBfYVAhDYuBpgCI=",
-   "module": "sha256-aCTAdJBpomPa8roa1yqcCWPHvJ65kM27yxCCiGkrQwQ=",
-   "pom": "sha256-pEspQHTT06GRjE6vHGLQXTmaVNKEr6Wdei7xhWhlmQA="
-  },
-  "io/ktor#ktor-client-websockets/3.1.0": {
+   "module": "sha256-dnr9WD7WI8oU7iTsSbhAO1bUNWoeQQpyYFr02bfFj2U=",
+   "pom": "sha256-Di1JFt/rE+LSRzCiv+v1W69RlRjX8hnBUqbmrW6qLbU="
+  },
+  "io/ktor#ktor-client-core-jvm/3.1.1": {
+   "jar": "sha256-3HNSBoFanfp2nJZNhjsX852CcVWpWVMs5xesy6EuzZg=",
+   "module": "sha256-CENjXDvN3YfWsKfm958QwlH4rTUGzBkrp+MtmPqdVmA=",
+   "pom": "sha256-FmsvLevYylLL8MQrpe3a5QS7Ebbcpupj8vDhkRJNjcY="
+  },
+  "io/ktor#ktor-client-core/3.1.1": {
+   "jar": "sha256-dnQfcHe3L6yrEp/ANXMs3JjjwXQwYSMskdkmaW+WHo0=",
+   "module": "sha256-HENLQIV+SHTQkQeY2WWDys7TW7VcdZN+SqrXXXSZVKg=",
+   "pom": "sha256-pwvXeScZY9OUOsWxO4t8fDJMYB8n/E5eVUe4cs0Hbzg="
+  },
+  "io/ktor#ktor-client-darwin/3.0.3": {
+   "module": "sha256-O0Edg/wkXBZoybo66A9bbsCY0NtihGiG/1M9GR+y4uI=",
+   "pom": "sha256-ZBKTcs3yCospz1hrwNB7CzEXXYMOQEC9ZCyzQ/VlQJo="
+  },
+  "io/ktor#ktor-client-logging-jvm/3.1.1": {
+   "jar": "sha256-scU9pJ/ECVY/TG+5oPfOsz7SoUYpNMmTkuWxzKDmqcE=",
+   "module": "sha256-f7fPWljnLO1KkqMpaj+2GEJ6sLksLArpQMacO9Jc/DU=",
+   "pom": "sha256-xBM/E1VdDRDkmrg0W1PtbsSIuer6z/klJC1jHHF/JJw="
+  },
+  "io/ktor#ktor-client-logging/3.1.1": {
+   "jar": "sha256-na5Gf0GrQpSqLxp6BGYuvkGziwxPTXgB8mJM6uyCReQ=",
+   "module": "sha256-5+ChGRMReioaTYFqFmrXAX4SNuP2A1sI7wiCB61wJLs=",
+   "pom": "sha256-HNgSST22zmdv05YtF8nvkxlUuJAIG1kFUn9Jk1aTZE0="
+  },
+  "io/ktor#ktor-client-okhttp-jvm/3.1.1": {
+   "jar": "sha256-T+9oV25+/zsrNG8AbTFhdX3/CuBEItSd8msBwPhdPsk=",
+   "module": "sha256-q5hd6r5DVjOOBS/BxArKsoYyEZh8TzGS7cUGBpi3tRE=",
+   "pom": "sha256-VM5iQXFRshxgKoGGb/MHk9VNUYb+Vk+dSWKPUIBDvzY="
+  },
+  "io/ktor#ktor-client-okhttp/3.1.1": {
+   "module": "sha256-lHmI2EdO0QQw8tOXS5byK0a9McDNOhio18BQOlTfx60=",
+   "pom": "sha256-bigHx/DYkJLQgIC3Seq2A4/Syoq91pHrFmxmeK5kgVw="
+  },
+  "io/ktor#ktor-client-websockets-jvm/3.1.1": {
+   "jar": "sha256-x+SdwwC+Z/PsxAt/w1643p32hcM6pbSqaYMsRzoNGmM=",
+   "module": "sha256-K9DsnywbSE/xkIHD/2mjNwuTrKsMACav66KPpIu0JxQ=",
+   "pom": "sha256-77mNIPrzcCEmODMnUmFJtSaKovcisJSX0/kDljVV1KY="
+  },
+  "io/ktor#ktor-client-websockets/3.1.1": {
    "jar": "sha256-6bdffANM7GkIuBQ/Kspj4WApYY2aO2vAYtep3VIc/Ss=",
-   "module": "sha256-hVU5Uj7H+TZonim81qVRWkRoMnLmxmn+rGwvVwY4Bgo=",
-   "pom": "sha256-zLrVizvEK9P7T3h52nBlArXWrYtvx2W7LlCscwlQ/Q8="
+   "module": "sha256-ODpIQKD4NNlTGOV4MEiGZ2kwcpm6ZoVuGp9ZbMpGEBM=",
+   "pom": "sha256-hbNOfoLxMoHliwVRIMaLyP9GhTSRfjvzMZ92vJP2Hjs="
   },
-  "io/ktor#ktor-events-jvm/3.1.0": {
-   "jar": "sha256-9Qvubvaud9Zq8cqikxgOry5HB2Jbo3bqAbG63GhrPoo=",
-   "module": "sha256-dwSrwVtchzCms5gLBYb6IXMfV5npzWCtzOVx0fQ+kf8=",
-   "pom": "sha256-ZFBlrde4FUXeXWBjsD5aRta0DndaqwGn132u8bO2EsY="
+  "io/ktor#ktor-events-jvm/3.1.1": {
+   "jar": "sha256-edJ+rfJ6J433kMSQ9XyZG+2TYLVaBbyfH3RLIjMLUFs=",
+   "module": "sha256-WJLv/yddO0Mise6kS906BoD3z/iXiO8WyAl3cKjF+eQ=",
+   "pom": "sha256-RUqm3g/VPlJIOZnKSd6VjwNBKx1GlF14lqJBsQbBjqg="
   },
-  "io/ktor#ktor-events/3.1.0": {
+  "io/ktor#ktor-events/3.1.1": {
    "jar": "sha256-bSRgzyLWbD7cYaoAAaPMzXhV6wc9hng0d6RqWDkfpY0=",
-   "module": "sha256-77Jj7IeSVLmJ9SFVEb0PPfRP2TEfjPgW390AjgHmrXI=",
-   "pom": "sha256-0TbbbuDfSqJYdEkJxfF1EpOqb9EAVN731xib+OYcrUQ="
+   "module": "sha256-wzRhIZmbL3rNh0doWOTY9aZkInpcOyQcc52dQoJb250=",
+   "pom": "sha256-mgwRaawFQZcZe8CPF8yCeXgjqcJWZHQd04GnazL9QDs="
   },
-  "io/ktor#ktor-http-cio-jvm/3.1.0": {
-   "jar": "sha256-U21gFSIw0tsje3mQjP0g2cb+B2sWxua1rB4vchlvKy8=",
-   "module": "sha256-qMBqDOc0JlZBdcm2GSEQ8t8u/dRKjnDLOiyJiI98CN0=",
-   "pom": "sha256-EOCpHTgbanvM/Q3O9MouQLqdU0F2tdzXbivVLet0zFQ="
+  "io/ktor#ktor-http-cio-jvm/3.1.1": {
+   "jar": "sha256-ZZVfvsiA9mb/MOXN7MM+Of/XwLZYwJ2niUlOhSjJTGA=",
+   "module": "sha256-peUjznqqEclSfeB7wxRak6lzc4Jl/TyB959reYeS5gQ=",
+   "pom": "sha256-/qMR8z1NKfV6m/wkrecn6vtFullv9JZ5qkVSpewTpo0="
   },
-  "io/ktor#ktor-http-cio/3.1.0": {
-   "jar": "sha256-0w16y8JrNH+elyNC1AvJIOqO6c4lx3fEwwi8Xg3Xa1c=",
-   "module": "sha256-ZC7T1+yHHwySuZ57bzTDeR2ydlLynL2V+YUmmxU0J6M=",
-   "pom": "sha256-HfisWfEco7p5vIyGxSHKxDjJ/2F+U2iju6JCBhkEd+E="
+  "io/ktor#ktor-http-cio/3.1.1": {
+   "jar": "sha256-qRf8ZAlmlJKqXB9j+00TVcdJBZI+iCXP71Q0Vju0qnc=",
+   "module": "sha256-zpUnEGKYRlbN9wmx3vIwThGij+tQpQM07Xnk+F8E7A8=",
+   "pom": "sha256-sCIN4cXz3pHqhu7SxkHXu0lSfD1iqeivo97xFkeLbaA="
   },
-  "io/ktor#ktor-http-jvm/3.1.0": {
-   "jar": "sha256-P0EdpykAU0yn+98U2ClGID/5zuX51Asdoa8LT1cxvAQ=",
-   "module": "sha256-oU2k9zOnbcdqFBFvO8AVuMmPfL++HYlREzmkwxgZLto=",
-   "pom": "sha256-Fe5Hvs3813fZg/86cCcIdwB4fIG3zSv4af3IlvwQS4M="
+  "io/ktor#ktor-http-jvm/3.1.1": {
+   "jar": "sha256-wQ4iEltDk+ZhJN35ediJmc/7C/vo1boZIkD7oQTRX7o=",
+   "module": "sha256-mzpLiic6QZ7i2L5SIsgbJvKRdrakojuBX/RKvDmrDeM=",
+   "pom": "sha256-8j+CYetHYjfH2lXKZ8awMFS+kGpCF1+/iIvOtIAhKGk="
   },
-  "io/ktor#ktor-http/3.1.0": {
+  "io/ktor#ktor-http/3.1.1": {
    "jar": "sha256-Cq9ELHFqJdZepZGTKYA8oilfnQ0GnKZaxbBl8QqCI6M=",
-   "module": "sha256-DxL4nKNTV9lrnDm4cZUNnyE9ionS5WTuDpWv0m5+GFA=",
-   "pom": "sha256-LvtRa0ILk1E3nABUgAQ9MPiBqMez9Cu6IFPtIVOL/xw="
-  },
-  "io/ktor#ktor-io-jvm/3.1.0": {
-   "jar": "sha256-il7/QB0MOnIMJxxigfO+fQXvln8/5FlVtWmL+wDS6Mg=",
-   "module": "sha256-gSNUqxpnUj4SBIH7TgWrzs44uKmf9jlsbm7BrWEUjh8=",
-   "pom": "sha256-T6wi6sVBy1+RGshwGYSYn6qgoPojWBBzvcXv5p7pVKg="
-  },
-  "io/ktor#ktor-io/3.1.0": {
-   "jar": "sha256-Tlqa/YsK7F5aAkkbOu5yrBmSW1FJu3eb4mqvGw0EhOA=",
-   "module": "sha256-8Xz++TUJcpoiIwv26n3rstVMkkpzHbGZMuISrtIZ+mQ=",
-   "pom": "sha256-B8tQUrWU625rE3rwzr7Rhwm0ddn6v8Dd8K2ebVp/mkU="
-  },
-  "io/ktor#ktor-network-jvm/3.1.0": {
-   "jar": "sha256-NaffB63nqBPYqacDoHexlIXQVqkGKkKD0Owupu5KQAc=",
-   "module": "sha256-RAdfrIxqmpYyk2k8oVSoEYw+Q1fq0J65Th7XZ+1CgE4=",
-   "pom": "sha256-j2N+rwDvRQNAoDQQCUIx8RdPXDoz/K2aYC0MkcMM30s="
-  },
-  "io/ktor#ktor-network-tls-jvm/3.0.0": {
-   "jar": "sha256-w6Xr0Z1DiWKpZFjTptuyJDJTxSjWtgloLPObh68bkNk=",
-   "module": "sha256-/tUy73zGrUvrVIBb82LrIiG1SHQkxHQIZw3HOFXOM04=",
-   "pom": "sha256-NLeibN8zzWUCpPOngEj5sgX5ZAqRBh5EFYx+lck9IiY="
-  },
-  "io/ktor#ktor-network-tls/3.0.0": {
-   "module": "sha256-zSpBln//ZOOe8ow60Hta9o2BF0C+eIJVCj24o8qgoAM=",
-   "pom": "sha256-WsIkLG+Uxz8ZmNky70+OxI8omNwjuunuPp5F1xdYChQ="
-  },
-  "io/ktor#ktor-network/3.1.0": {
-   "module": "sha256-gsDJkXe2+YxWXSF8i4bonB/T42CkKEY2B7IjiHdVwig=",
-   "pom": "sha256-V5eLmjmB749yVREEyO0a399PWXMHgGBU0y1666tPleQ="
-  },
-  "io/ktor#ktor-serialization-jvm/3.1.0": {
-   "jar": "sha256-NDLU8a+TRRQW5n99GIeoNje9qcPjnTHHywI2UzTG7hA=",
-   "module": "sha256-CI6+D4Mq+/jv6TT2pmRGroLRnfb0VUtqK+YsR/VwFHM=",
-   "pom": "sha256-y+orTEUZ4XwQtkpapB1HLQJPkkgc7szH+FLoHgSOM4M="
-  },
-  "io/ktor#ktor-serialization-kotlinx-jvm/3.1.0": {
-   "jar": "sha256-6X+C+3TaM45Hji4O013rOWkkL1g7huCObtTMr4bZDMc=",
-   "module": "sha256-fFyoIYI9Gozk696di04VxHb7TQ+r7hUsp2Nrk3PQPM8=",
-   "pom": "sha256-pA3qgfyR1usjRtDj2ovBWqYWiZExObM+H7Q7PZbmd0w="
-  },
-  "io/ktor#ktor-serialization-kotlinx/3.1.0": {
+   "module": "sha256-Bj/oGNpM0JsqAR/mb8lAX/fiuetFaPVekpbQoG8sPA0=",
+   "pom": "sha256-scSnlJ/nls6z8YMjWYqDxfk9J7U2VFFg4o+WIGGPn7s="
+  },
+  "io/ktor#ktor-io-jvm/3.1.1": {
+   "jar": "sha256-MYuRb0fIUXCvS+6fD0VQsODt7Ky14dwsKCl3bI17yas=",
+   "module": "sha256-J2rXuOWEtkb7XV76b+hFYvhC9Dzwvj/UlkVd/z51ydE=",
+   "pom": "sha256-YRjAOam6H6htK4CxoZ7Iy/xKIvUZ6vA/VFdXzTqxd8w="
+  },
+  "io/ktor#ktor-io/3.1.1": {
+   "jar": "sha256-BmMpBxp6pR7w7K6ukIYvweWwYiEZ/DhUTpd/IJCiHK4=",
+   "module": "sha256-4u15APMHK4VkiSseR1fzRWyJ5HV+nnfcqf8W3DmIiFA=",
+   "pom": "sha256-mna6AnP0Vy1oTURo784BtATSSsWzokuK4ceWQhx5D+c="
+  },
+  "io/ktor#ktor-network-jvm/3.1.1": {
+   "jar": "sha256-CJy7uU8kt14+TEQBuu/ZWG9bFcnYAKbpPzCmSxlZsjk=",
+   "module": "sha256-AiZQk2xYwEEStePfJD4zaQDmtyKbCkUl8cn1nIPeeis=",
+   "pom": "sha256-GUk3Y9TxFQvCKfqdD8yERJOQw+q8txxc+yRVupmmkWU="
+  },
+  "io/ktor#ktor-network-tls-jvm/3.0.3": {
+   "jar": "sha256-ZempFukY/HbdcnZNFyNVBhkOweyS3XpGMyRrLbElecg=",
+   "module": "sha256-d2O+Gr5enLmrd5ii7Z1WrueXP7n0/GkQeiU5tPHoLzY=",
+   "pom": "sha256-XEikU+exeTmHm03DXcKFI1rEIbvcvfvn+3ZCuSKy9VY="
+  },
+  "io/ktor#ktor-network-tls/3.0.3": {
+   "module": "sha256-0DTFd5brv3trsojCP7MT1lFEOkicM/IlwrlXJxEQ6Xc=",
+   "pom": "sha256-CmAOztFauAGe2zQJT8lG19rufKH8gyzG2mAKkjR+zTk="
+  },
+  "io/ktor#ktor-network/3.1.1": {
+   "module": "sha256-gP7XcFwFdzTMk8+cf55cD0lo+nWMqlDjvpH+YrpoL5g=",
+   "pom": "sha256-QLSG36c91ynR99yevJNL5z3pJSKFnbKWqE/28gyGw2Y="
+  },
+  "io/ktor#ktor-serialization-jvm/3.1.1": {
+   "jar": "sha256-nJldXoF13kgYMCplAbuZqOEZ1GI8dVUt32DuPWbF594=",
+   "module": "sha256-TvQH316/TX58e5s19DVmPe10KsUeJcoelb6dOWJtv6c=",
+   "pom": "sha256-N7BrHSbkoMBbuMk+puGnHZ54zf+XndPAmkwaFFPS4aM="
+  },
+  "io/ktor#ktor-serialization-kotlinx-jvm/3.1.1": {
+   "jar": "sha256-UGynsB5FAvvYlIZP5A1KhGwLR6WVTU01+8TI+ABI16A=",
+   "module": "sha256-R3hXpALaI/FAd8cdDC3qsL9YfRkonR2JIjBQLK5nGbI=",
+   "pom": "sha256-+qg/wXYrGtneZ6sAj4apLQ0FibrTvA8KyEoKYNSGN0k="
+  },
+  "io/ktor#ktor-serialization-kotlinx/3.1.1": {
    "jar": "sha256-2oyEt8tTnXIG/6oFab9erGGiwZScvnB9MJ3s58xZNME=",
-   "module": "sha256-wfEmLHQ+zdEZSVMtE0kKEwj702FaJplWbdIAXCAvKcA=",
-   "pom": "sha256-Wb0lN+w0H6ABitQHEWzaGfBlM23vFiU0YDWTkLvQOoY="
+   "module": "sha256-A/l5EFJLtQLF2/pkXc8PdIlRT25cynPWbPh85oX9PFk=",
+   "pom": "sha256-xTkjB+ik4dwgJZoqIre628d2DM8ICoyH0cFXAPuV9OA="
   },
-  "io/ktor#ktor-serialization/3.1.0": {
+  "io/ktor#ktor-serialization/3.1.1": {
    "jar": "sha256-/mRerfpBDnOiNtQt1IDEe++XxPyVN896xb5TfIVKYNc=",
-   "module": "sha256-UqkiRx6Ckz1gqw+cOWEJOufZyGn8peVE7LwOodjsgTk=",
-   "pom": "sha256-vy7tiefujMD1QksZyIt61Dw1gapwyOe0QT/Ku81dTY0="
+   "module": "sha256-Lnp0xtJFkGOeRvOt5X4D4hGL0l27Kn4FFP5PiMoCA2o=",
+   "pom": "sha256-e0xBuMWwvFPneI6U80sg2Tee1pkMkCuLna4CHKvBoUI="
   },
-  "io/ktor#ktor-sse-jvm/3.1.0": {
-   "jar": "sha256-vmKPzfnrcZSeAIEvHKJZ2SoXOFQPWEKskUsyyNnxP3E=",
-   "module": "sha256-+NijcNxryur9/vTzhMYR6DYSqbzgaQovh8Tlw+o3QsM=",
-   "pom": "sha256-vPA+SAD7NBDF18BwT7y1DpbjSSfaxQePnKs/WJYKgVs="
+  "io/ktor#ktor-sse-jvm/3.1.1": {
+   "jar": "sha256-9MoU6LzJPLDfazwRhRyAzeDsTFMvOifdxPbhfN9QlfI=",
+   "module": "sha256-wnFsMZK+6WMzsz49jrTSdLuqZYKOdwAAJfzFky0xhcQ=",
+   "pom": "sha256-Ebf9pIb6xeXY0vs0ey8bLdpvGMIgozJ7FdwEDv7vxcI="
   },
-  "io/ktor#ktor-sse/3.1.0": {
+  "io/ktor#ktor-sse/3.1.1": {
    "jar": "sha256-nyZF6uMb2DBQYGAzR6be4HVKivytmn2mQoVq4B7VKrA=",
-   "module": "sha256-9FNsWXTjLSSZZR2Mg8Z8dfInuVMLWKgotujEImBvp3A=",
-   "pom": "sha256-xDqWseHWISVzRX1nE7SuJne8qsi1+Wg9N9oV0Dvr/vc="
+   "module": "sha256-O/XgdWtXZX72kbUV/UekraLWexcmh2C9pJCe7KXs94U=",
+   "pom": "sha256-555aU506JSbasDuU/4PFFVe46G0dHBFveXLdb4qB9ZU="
   },
-  "io/ktor#ktor-utils-jvm/3.1.0": {
-   "jar": "sha256-vCaVMIeaHbaWH0zz8/epX/x7LNo+0N6Y4VsT/k3e8NM=",
-   "module": "sha256-kRfk2qsKCiGOypjhUZC/FNwE2LyUyKWQAjUqQM0AUjU=",
-   "pom": "sha256-1lqKIrErRQ+KNaKb9SFOx3qM32Of/bxBzCrhycO2LNU="
+  "io/ktor#ktor-utils-jvm/3.1.1": {
+   "jar": "sha256-MXZ8uCHKB3KftclmDjjYgZ3Jo7jKm4u2q1D/a9BMuCk=",
+   "module": "sha256-YE7wk8++XQq2CD/73rAjNXZASXMZs/ipoN1a1SYRQh8=",
+   "pom": "sha256-LUGC3pBGlMdY+c9CxicYgMpM2EFWdBYB2t0zKyMZ7wQ="
   },
-  "io/ktor#ktor-utils/3.1.0": {
+  "io/ktor#ktor-utils/3.1.1": {
    "jar": "sha256-D/r19TJIfFKtT0URCyYttab5J7f4GdyjRL70W6YGiVM=",
-   "module": "sha256-kMyn71I3msfXwhUYACu6ccpjH2V8UpjXFeDOc71psmg=",
-   "pom": "sha256-vA3hI+y41AKXAjXCGM6PDaaEEkTjTZSq7YV2QOrGVa0="
+   "module": "sha256-vnVD0+g6f+TAgP1UWgXSXPsYfcAwg2IkCbv3Yg7HibU=",
+   "pom": "sha256-OWwgs5DCmMIdK4M24tPWSSfzmoj5zPOaew2h/xkcP40="
   },
-  "io/ktor#ktor-websocket-serialization-jvm/3.1.0": {
-   "jar": "sha256-cmDuBJAdOKLIgXEp8zNUESUQa7bFOOSI03Zh+eYootc=",
-   "module": "sha256-fvVAXOvtB5wHtCX0XnmKycM1jsEcqsnWkeplzBJ2HG8=",
-   "pom": "sha256-2vu1i3OABEHo4hUkZm9p/UnfHbHF0qXmaw2Bw9ewkgk="
+  "io/ktor#ktor-websocket-serialization-jvm/3.1.1": {
+   "jar": "sha256-+zaNzbdiPHF4rKhjMiJknLFRBkaVS0m6NZxckm+Y/EE=",
+   "module": "sha256-SKFYB5qMwz5EBDrEkaVFtWNL5oMiY44INoclZIenLR0=",
+   "pom": "sha256-emkQogxJM7X00SJanW4uaE2RGvvxSVFiEO6YBbCyYXI="
   },
-  "io/ktor#ktor-websocket-serialization/3.1.0": {
+  "io/ktor#ktor-websocket-serialization/3.1.1": {
    "jar": "sha256-ppr+goAKomVEiocPZbom2UxsdWTIY7aa9Owuf4XRcU4=",
-   "module": "sha256-d8pHWGhriIwLIaIAoctC1l+dKN86KEsuh19/AfQ+Rtw=",
-   "pom": "sha256-o2lhLku5i7Sdqc3sFqZasx5vXW2ebm0rWvGIfPVM3T8="
+   "module": "sha256-y6bmysD6XrDCG2n1ZfWaSSFPnEnc6Qrq8L/QWEyV7fQ=",
+   "pom": "sha256-GarQzpRZpleFsOJ5XY+87sf0o65DOfy9KrV8Y6zdQ6k="
   },
-  "io/ktor#ktor-websockets-jvm/3.1.0": {
-   "jar": "sha256-LOaH+nkfbr4s8OYiaWbFjuV+bLn32DcUXo6zr3jjNBg=",
-   "module": "sha256-HbcG2oTLjqHXEU2qrl08QHBZJtPFxfjnQpOuqZqHz1U=",
-   "pom": "sha256-PBBKITpqL2DkSKgEW4pwa1jFATWjj1DyfP5D0NTgzG4="
+  "io/ktor#ktor-websockets-jvm/3.1.1": {
+   "jar": "sha256-INrwtfeSnXsLIH9WMN1SPUcYLSUdysUzqbGcqCQG69s=",
+   "module": "sha256-IIfo/BNzNDnJk6E0Cl7+ontaV2czRCONpcHr3uLMMAk=",
+   "pom": "sha256-grzt+ITD43sODDeuhHhiMxOpyTn3NTXoQuKqKwEE7Jw="
   },
-  "io/ktor#ktor-websockets/3.1.0": {
+  "io/ktor#ktor-websockets/3.1.1": {
    "jar": "sha256-Crlm6gjSDft9unCdJksxt4TU3T4XNFZjjprMc8Mn9KE=",
-   "module": "sha256-Jqb+olhdQfgMqzDsBpj14xrvZ/IzhFOSd0Ds6hTOqc0=",
-   "pom": "sha256-AQsfSEfcjDVKRfvQ/O8WqTmPsi7lioswM8JDdmBfaEE="
+   "module": "sha256-NaXY4UALTUsTCqUHVhdEoG7u55c17bo/qrW+yVFUBPY=",
+   "pom": "sha256-UBJv8ak1FyiMAYseKTCfOozAfimsqU4WIpzV6LKjZNc="
   },
   "io/netty#netty-buffer/4.1.93.Final": {
    "jar": "sha256-AHx9nDeN8C05BWfQ1931Qv/dsCG3MT2/UCOSET/6uwg=",
@@ -2375,77 +2371,77 @@
    "jar": "sha256-kcdwRKUMSBY2wy2Rb9ickRinIZU5BFLIEGUID5V95/8=",
    "pom": "sha256-lD4SsQBieARjj6KFgFoKt4imgCZlMeZQkh6/5GIai/o="
   },
-  "media/kamel#kamel-core-desktop/1.0.1": {
-   "jar": "sha256-8vKOmPKlyGT/PHcEyrH0BQkYGsp07Qcz0P0+DR2Zw+8=",
-   "module": "sha256-CKKOsNNILL/MVX4eNg5YSEBWr0cKOfmzDZkLyiKZIr0=",
-   "pom": "sha256-/9V0d+0R5jbb9z0u6zw9ZPi6k4CpwDcKx4tqSbnze4w="
-  },
-  "media/kamel#kamel-core/1.0.1": {
-   "module": "sha256-H4FkNQdjPKhfz2S3yuvawg0mru3nm5QuvEHIooyg5Kc=",
-   "pom": "sha256-HN563jjU0YGQRjG648IZ0yD3nQ0agoTbTCYZoY98jYc="
-  },
-  "media/kamel#kamel-decoder-animated-image-jvm/1.0.1": {
-   "jar": "sha256-SVItvyv5ILBqn+cR2fnlU/IPLMvKyPgL16UD8f5wWVU=",
-   "module": "sha256-fG/Oz6p5DSvMU1oMy2i90w9Wuqh4VGxxL12b6QAi69A=",
-   "pom": "sha256-0rTizFuE/zZB7f0bgvm8gSitaKv59SRdu9sUXvjshF0="
-  },
-  "media/kamel#kamel-decoder-animated-image/1.0.1": {
-   "module": "sha256-PTstgotFXOJ/IDn+68g0Y14z2CjE+K5b/Azw0KZ0vjA=",
-   "pom": "sha256-s9YLVLRetKBzBcSbHTAs5ARfq0AzU9GPrJZdUaieG1Q="
-  },
-  "media/kamel#kamel-decoder-image-bitmap-jvm/1.0.1": {
-   "jar": "sha256-YJ8Kq8+FBtNrcg7BzuUZO/BJqWi1cMb1ACmGokZ3bqA=",
-   "module": "sha256-Hj8292JjzDiNFyosy2mtPdgnY856U71BWpNHN6JXykg=",
-   "pom": "sha256-TsyEfyOCza1utcvDidlsTTx5P2z/SdsjS40KBBVoLF0="
-  },
-  "media/kamel#kamel-decoder-image-bitmap/1.0.1": {
-   "module": "sha256-bGMQcs47rFFKZtxyfPG3+Y3q9FW5omsJHUUMOFsA9NQ=",
-   "pom": "sha256-2H7DNLj5q7ydVwLOuasaj2wBCSblSwHPa7DZXsYPXFw="
-  },
-  "media/kamel#kamel-decoder-image-vector-jvm/1.0.1": {
-   "jar": "sha256-yt6sb2hn2pNOYwhsvvA4zXbQYP7BaAbCnSSKddGUGgE=",
-   "module": "sha256-5fkYIJR3T1ape4M0kyi/WcYfgnqgwwCy02yEfBCJYTU=",
-   "pom": "sha256-xHylt0kkZXXK1JHg6thTVBafGpZsG2swu2NPm0PW5aM="
-  },
-  "media/kamel#kamel-decoder-image-vector/1.0.1": {
-   "module": "sha256-2zU1AaJ92tjuTAs+BXrnDgf1dxTvMFxAFdUbHV4DxOw=",
-   "pom": "sha256-U27v42PhrWYaZuPN1q5Y6dK7TYTo7t+6AAfoQF3ykHs="
-  },
-  "media/kamel#kamel-decoder-svg-std-jvm/1.0.1": {
-   "jar": "sha256-ERkO0a3BAKbPH1DgdnxHWGB6m8+heC2yZ1Vf578zZMY=",
-   "module": "sha256-KtMHGYxMW2yHCKSFdNeHJ950taP/KPwha1yls3EwDVI=",
-   "pom": "sha256-BBMl8hh54taGflYEuB0uwI6VZvi0ozxzYNqwvTsY8V0="
-  },
-  "media/kamel#kamel-decoder-svg-std/1.0.1": {
-   "module": "sha256-wQW13UlxDGTDkWUkPgK2FpgNi8WN7V+3e/kEfHdOR10=",
-   "pom": "sha256-onFDz/fQpE9590nSpZnX6iaH7oafEK8MjkabCYcZNPo="
-  },
-  "media/kamel#kamel-fetcher-resources-jvm-jvm/1.0.1": {
-   "jar": "sha256-waJjSnPzMBsj21DVp90moiFGpbgp8IMMsQIdhLch80I=",
-   "module": "sha256-1GTYoXbFRIau3JzvaQfon7V2B5Xtr7WXDgXFwX15zB0=",
-   "pom": "sha256-ssYSzIH/yo138/ZgDq6UgT9hYamPBnllM2H2g52Igww="
-  },
-  "media/kamel#kamel-fetcher-resources-jvm/1.0.1": {
-   "module": "sha256-//HU2afNeW4SzaPxdhZyIjfSZNZ6lTfld/+X1d+jSxY=",
-   "pom": "sha256-VU0rk/zn0iyxqraaTEq9OKH0ug9MA6uOY4YRsOmJbOo="
-  },
-  "media/kamel#kamel-image-default-jvm/1.0.1": {
-   "jar": "sha256-/CcFqll+8JmLBj2FkiWajx0HcfzReIjPL54CYD/CiwQ=",
-   "module": "sha256-jcOjGd53g4DBbJCxI9MfR0FgBUsHDUF6UFsUDdu1k8w=",
-   "pom": "sha256-Wj+xE+vtx9mCeSGmns8aHnIOPPLmp9HfC88eQSi/vNY="
-  },
-  "media/kamel#kamel-image-default/1.0.1": {
-   "module": "sha256-SFbCHa/OFee6/3kqMXUFUPsJJ+qyfhucXDyhdLK1p/Y=",
-   "pom": "sha256-83dDAmegjOsqSwGiZj6K18Ur63RjP+McmtbnnDzG22I="
-  },
-  "media/kamel#kamel-image-desktopjvm/1.0.1": {
-   "jar": "sha256-vgmSUIpe4daxBiqdbPUJGBL2BgOLrS6c0waIl1L9Ln8=",
-   "module": "sha256-O59acoMjfMgzDcGJFaMlj/tkyzfJuSv+F+E0KH5YrfQ=",
-   "pom": "sha256-YIiiImO40TkdYTIPYsQKsyPAZsY9XVCkiZsujhMQXsQ="
-  },
-  "media/kamel#kamel-image/1.0.1": {
-   "module": "sha256-faLXSUC3gTNAbabysCyh9o+WAK6wO7fOLvdxHTodonY=",
-   "pom": "sha256-QXovGqqUSErVNV0ylHdRkhVC/TgIKtC7YWQLBEMMdWg="
+  "media/kamel#kamel-core-desktop/1.0.3": {
+   "jar": "sha256-m4nGE9ob+5QGt9GJqeI9aWKiMNo9iT3OrkyAgmtCKi4=",
+   "module": "sha256-tBK113hE41ucjKGjOWTWFz5aCVRMfrZOVJzjpXotxuY=",
+   "pom": "sha256-TerujjxdoL8Z72/IWuE2jqFAh4CgzGU0zKYiOd2CH1g="
+  },
+  "media/kamel#kamel-core/1.0.3": {
+   "module": "sha256-2TgYy+y1+ZTmCcjEPslBNZdRwli956+z3P7qBRNKPr8=",
+   "pom": "sha256-1lEGTmSPnj+93E8F0q7vGd25TluddeJy9pfEJLn9omc="
+  },
+  "media/kamel#kamel-decoder-animated-image-jvm/1.0.3": {
+   "jar": "sha256-jQDIPxxlI4nOxfFAkub8Tejvf1RXPeXuX+7VwTjP940=",
+   "module": "sha256-ukMZYDHp1jhvfroNjhs8gW8HPB5eDEynQyO4Wj6YpkM=",
+   "pom": "sha256-0kzJCeH/kdax4lCQs5Tv7gEPr8/oyDdcOsGm91D+n5c="
+  },
+  "media/kamel#kamel-decoder-animated-image/1.0.3": {
+   "module": "sha256-pyqq9CPr41L4/AT/AXiOYZ4Dv5xUloOGZsrKEDEMY7E=",
+   "pom": "sha256-1/dHXOhhbhJPAN8LIzPzl3gU+BTHI1JF2+vtB+IrMIk="
+  },
+  "media/kamel#kamel-decoder-image-bitmap-jvm/1.0.3": {
+   "jar": "sha256-BPYNQ4+BSNaAaG0DI4/ilYHQGKgqXqknND5NSRemEdU=",
+   "module": "sha256-HZtlNaQ6C37/AQCg5veE+7C4tioB1mWJrvOzZ77Ff4Q=",
+   "pom": "sha256-iW2XWHIDUa5YH+pDfYFuSO+SoUuULcNBx5QLngpm0TQ="
+  },
+  "media/kamel#kamel-decoder-image-bitmap/1.0.3": {
+   "module": "sha256-rwdeSNcwgedRL8iUJTO3u0cIV9fAtcgGNw6QCyeQljg=",
+   "pom": "sha256-yHHIE5qNTTQfM4YWaF7TF0NlCwM4To4jxSxapU4kmzE="
+  },
+  "media/kamel#kamel-decoder-image-vector-jvm/1.0.3": {
+   "jar": "sha256-BvyNeybR5TQ6XEYOSZ6leGjomVu3Q3EgnCSxEz4Zhfk=",
+   "module": "sha256-RFxysOMU6tKqSioPsaWPsAAhO7V3nlPXB32HosqbkXo=",
+   "pom": "sha256-Zzps3hAdzUTbwJ8ntsg94ulSE/yf8K2GX8p9g8Kvajk="
+  },
+  "media/kamel#kamel-decoder-image-vector/1.0.3": {
+   "module": "sha256-WyfQwsnb8/UcQkmBooHbbZ4N0WrFv7Y0OQSn/pbAF3U=",
+   "pom": "sha256-vb49iGZKN5LlPZYiXZ5oKm6iyMfRr7xd9zlheKvlBFs="
+  },
+  "media/kamel#kamel-decoder-svg-std-jvm/1.0.3": {
+   "jar": "sha256-MhvioCqjRcC73z1MdQHSUD2SZkS2F/+r+lwqt4/o/Wo=",
+   "module": "sha256-5Q35QLy9OfO0/ARkaxCsZsRsEXA2QTa8xI8sXSJqEGU=",
+   "pom": "sha256-VYTIZExk5+fshr4webvYsBfJfxogFdhrFj8eeErZGl0="
+  },
+  "media/kamel#kamel-decoder-svg-std/1.0.3": {
+   "module": "sha256-UZ7WEclBJFGIpnf0YqiuEFKFYPJVKmiljlMfi0WqXv0=",
+   "pom": "sha256-SI3+MzbyOJbFvAzzp02YHW4drycn3rJBSGXA1X1qzOA="
+  },
+  "media/kamel#kamel-fetcher-resources-jvm-jvm/1.0.3": {
+   "jar": "sha256-vQanMhZHbjnFEJrUt2evxdFLun3nCDnGlxIEDC6l5Nc=",
+   "module": "sha256-YSrhheP1voMTw8uRMQ06Mknr8qbztUEfyMtvRtZPIww=",
+   "pom": "sha256-VFPkUNHQ15xdA4N+q0aWe8ecgfkM3sR9lTvutn4jKCA="
+  },
+  "media/kamel#kamel-fetcher-resources-jvm/1.0.3": {
+   "module": "sha256-UDwi1DFD7otEMj31Mp7EWKh0pQ8Ed3moBT2ti6qNo2s=",
+   "pom": "sha256-Gl1KhMqrvsoa5+/Vj7QUMzBpissbrhfy/JLmslG1mps="
+  },
+  "media/kamel#kamel-image-default-jvm/1.0.3": {
+   "jar": "sha256-xJ4Nh5CbEp95lWCDE2b0Zd5gH9zm51foBCi++uDRSCo=",
+   "module": "sha256-49WsQtmXpkC1xcpxj37QW6XC8emZX5zvNBJjEWDaKlI=",
+   "pom": "sha256-PimqtFX++AHiwFJilp+7wX+U3dobCnJ40/yKNe/7qu4="
+  },
+  "media/kamel#kamel-image-default/1.0.3": {
+   "module": "sha256-e75OkIMU1Edg06Mx0/f5xJOPNz2360D/MfQfl7BCMxE=",
+   "pom": "sha256-MvNPS93pSFDGpfafishZy6OrrRnJ3CGp9Frfp5LD7bk="
+  },
+  "media/kamel#kamel-image-desktopjvm/1.0.3": {
+   "jar": "sha256-4wHHtPxXOdauRkyHE4+zyFDQeX4QblUTfLqP0p6Tu0o=",
+   "module": "sha256-STaTkbwbMuPz1vwSmJbw5IhbM+Up3V07cJ1xIOwrYj4=",
+   "pom": "sha256-ZrkkU/YoGsG8oThDovdhaygQ8J1dIPdwiC7SNAfwD+M="
+  },
+  "media/kamel#kamel-image/1.0.3": {
+   "module": "sha256-afbKsRnkFQOC0KN4jlYlwR9JSwPdMy5a7GdyrIriaC4=",
+   "pom": "sha256-NiGwn5E0JyUU0zDRWqkgYB2yVoWPdV8j0UUFYuNr5rU="
   },
   "net/harawata#appdirs/1.3.0": {
    "jar": "sha256-Ec/xhOuqapqAb+DB5yK+/L534Jm77hSRZ9loHCmdE5Y=",
@@ -2838,9 +2834,6 @@
   "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.8.0-alpha01": {
    "pom": "sha256-YbFTCdSbp0XokizBqBweVQPDeDRYw6P6mFLgvgcYdgA="
   },
-  "org/jetbrains/compose/desktop#desktop-jvm-macos-arm64/1.7.0": {
-   "pom": "sha256-WIlrEnKu7QOcgli6rohipcNQqRgL5uaabEz8p9JOoa4="
-  },
   "org/jetbrains/compose/desktop#desktop-jvm/1.8.0-alpha01": {
    "jar": "sha256-2Fs6ip67CdNdBJYtUb4EBssU13pStEA/Eubz5Wg9shI=",
    "module": "sha256-s8dcR+03nO0sGJCRwHxlq18fD157xN3IV7mQSWqrGsc=",
@@ -3343,19 +3336,27 @@
    "pom": "sha256-WNEd7mRzBgHy+guQDSYwXzJrEOmMRyN1BXnjCiPHYRA="
   },
   "org/jetbrains/kotlinx#atomicfu-jvm/0.23.2": {
-   "jar": "sha256-EB/0P/Vj/KFnr1remMO2m/VpAQ6rdFATuE2JVQNNOzw=",
    "module": "sha256-9frJHDc6AJjlzK5iIeibtxoUkM9qiUnuNI1G7hyo06Y=",
    "pom": "sha256-WTrWZUvtuP1m4DrQfQxIZ6x3WjgPTiYOFI6p26pTRU4="
   },
+  "org/jetbrains/kotlinx#atomicfu-jvm/0.27.0": {
+   "jar": "sha256-K2hGQXAHCosIXYpyJMfAAtvWXqFOH4uXqWBRFaJS9/s=",
+   "module": "sha256-zi6Gt1JxP/5nAUvdHhLvKQxwLom/rLh6sn+/3X4Tusk=",
+   "pom": "sha256-WyUzVczAbyUcuFKuBHKkLV+9TQKZWebXgj6dE56gPZk="
+  },
   "org/jetbrains/kotlinx#atomicfu/0.23.1": {
    "module": "sha256-Pokf5ja1UQgZIQD884saObzRwlM+I8Ri/AdkTur8sg8=",
    "pom": "sha256-aIt5ABn0F87APmldZWexc7o7skGJVBZi8U/2ZEG1Pas="
   },
   "org/jetbrains/kotlinx#atomicfu/0.23.2": {
-   "jar": "sha256-XpKu3AKKcHKqrkQ3TjEWXyP+IrEeebmWALkNLgJ1wZQ=",
    "module": "sha256-UVMN4oSWehXiEcmFY8qdI1aJm4yzMXBFYLBkWt6sbcA=",
    "pom": "sha256-QlA7zusRzeFIh3T7DE+chWM6juD6XSLTNyYMLfUKkrY="
   },
+  "org/jetbrains/kotlinx#atomicfu/0.27.0": {
+   "jar": "sha256-oiN62Ro9NklP+yVW9MWYicgfeuO177RF0S7NCQs3xuk=",
+   "module": "sha256-umecB1fjmeaKmfl9c4QosvtwB3F93/Dx3uuoYrr0RpA=",
+   "pom": "sha256-e3Fbn9t9MTr8hRjV/Kv0LrSfzNbNf/RHNqEF6AmUBdg="
+  },
   "org/jetbrains/kotlinx#kotlinx-collections-immutable-jvm/0.3.8": {
    "jar": "sha256-cumpsAA+xSVLY4GG98oWdbCABr3eTJxMWJlwNCzNLnc=",
    "module": "sha256-ak06jrdCIbQ7CP4hv5Vcq9aROJd9z3j4b9DvYiC3Efc=",
@@ -3405,15 +3406,15 @@
    "module": "sha256-P8dvci/OUdZsWememwHmFMozLBpiW1j1/7H/ZvoBGgA=",
    "pom": "sha256-pxygooWV1T8YLSaT9FWC0KsuhQYYe4azqQWNMUR4Y2c="
   },
-  "org/jetbrains/kotlinx#kotlinx-datetime-jvm/0.6.1": {
-   "jar": "sha256-vJSw/LRGR0LwLPVKPo2557FBoaBSyo3a9mKmCv+iFTA=",
-   "module": "sha256-TD6ZN/gsqoqCxB/jzmCve4CsgIIV2JEpoAiRqh17G08=",
-   "pom": "sha256-TS2c2jKNud7cpwSpIUNU9KrEEf7+gwRl6CZLGnCCPZg="
+  "org/jetbrains/kotlinx#kotlinx-datetime-jvm/0.6.2": {
+   "jar": "sha256-ECdkkhEp4eRKdPQIt6C42sbRiSxgQuDkj4vbu/eMbS4=",
+   "module": "sha256-NU2xXaMv4YfblMbCNe96hDNrLdx5PQw3JEOZ320Kx9M=",
+   "pom": "sha256-OnOPkC80uNtLRGTRs9kj0mVuLKzEY2woadrFIO/Rbik="
   },
-  "org/jetbrains/kotlinx#kotlinx-datetime/0.6.1": {
-   "jar": "sha256-dk+WAWgzrIzf5m/xyoIJCPVeHy5ucKMCo33l1E5l9/0=",
-   "module": "sha256-ZoDoXgAKb/ckfN38YkZyPzlXCWzT7qCp9/Qqumlzaug=",
-   "pom": "sha256-Wx4Ylt2DYUnbnUuSIRXKxiIrDKKIm1VDTbi+hOI0wUs="
+  "org/jetbrains/kotlinx#kotlinx-datetime/0.6.2": {
+   "jar": "sha256-gZ1OTgmmi0foQqBHN7568eGyqyM6VvauSTp57lj3Jrs=",
+   "module": "sha256-F5UTkzbHp4fwwvvyHSFc/1mRxx+AIZyjyiYOA0eIzCg=",
+   "pom": "sha256-6LX1lHxGTDyHzUJEdZ1odW/Db3pvZGQAFHGmXEX0z6U="
   },
   "org/jetbrains/kotlinx#kotlinx-io-bytestring-jvm/0.6.0": {
    "jar": "sha256-uqd6eD1wpmr4jWiYodSXHkqoTmKyZBgFc3m98J+1uto=",
@@ -3531,10 +3532,6 @@
    "jar": "sha256-jWPZLGbPlPtqixUoCQA51zQfoopQbx3xEytbS7St/dI=",
    "pom": "sha256-/5OJLge2yN5cvikxonTv47vhrW5MHkiMhrbOU6zlwHk="
   },
-  "org/jetbrains/skiko#skiko-awt-runtime-macos-arm64/0.8.15": {
-   "jar": "sha256-FoepnFtMLNiavGVlVmidzgGkaBKSqTzu9KnEl+nhQNk=",
-   "pom": "sha256-e4KThaZFcZwANJjph1MCGfssKV7TwosVbio3nQxf/NQ="
-  },
   "org/jetbrains/skiko#skiko-awt/0.8.18": {
    "jar": "sha256-Y39d4aII8TaKxRtaKGpIJ87IKM1i3aMy3DQAuFQ+JD0=",
    "module": "sha256-x9JON+j/js4Y7OdEg0Fxcnor1L7z6/hZBlN1in0Bbmo=",
diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix
index 3e57f8780059..19623298cc9a 100644
--- a/pkgs/by-name/ke/keyguard/package.nix
+++ b/pkgs/by-name/ke/keyguard/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "keyguard";
-  version = "1.10.0";
+  version = "1.10.1";
 
   src = fetchFromGitHub {
     owner = "AChep";
     repo = "keyguard-app";
-    tag = "r20250216";
-    hash = "sha256-hTWHy7A59Xu2h5POo0nFNF7PrRNj1LU6WhcQKXsRGS8=";
+    tag = "r20250226.1";
+    hash = "sha256-yDg3Ge+eI3UPVfvBUzDG1fmthgSaDkOMjPa9v90Bi+U=";
   };
 
   postPatch = ''
